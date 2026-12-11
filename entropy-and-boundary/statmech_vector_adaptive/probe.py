"""Old-witness gates, Gaussian checks and Gibbs mean-matching census (nats)."""
import argparse
import os
from itertools import product
from pathlib import Path
import sys

for name in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[name] = "1"

import numpy as np
from scipy.special import entr, logsumexp, ndtri, rel_entr, softmax
from scipy.stats import qmc
from scipy.optimize import brentq

ARCHIVE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ARCHIVE / "frankl_statmech_sl"))
from witnesses import scalar_union, tag_check, parameters, finite_bulk
sys.path.insert(0, str(ARCHIVE / "hybrid_k_attack"))
from finite import families


def entropy(p):
    return entr(p).sum()


class Law:
    def __init__(self, words, mass=None, n=None):
        self.words = list(map(int, words))
        self.n = n or max(1, max(self.words).bit_length())
        self.x = np.array([[(a >> j) & 1 for j in range(self.n)] for a in self.words], float)
        self.p = np.ones(len(words)) if mass is None else np.asarray(mass, float).copy()
        self.p /= self.p.sum()
        self.m = self.p @ self.x
        self.z = self.x - self.m
        self.cov = (self.z.T * self.p) @ self.z
        ix = {v: k for k, v in enumerate(self.words)}
        self.join = np.array([[ix[a | b] for b in self.words] for a in self.words])

    def union(self, joint):
        return np.bincount(self.join.ravel(), weights=joint.ravel(), minlength=len(self.p))

    def tilted(self, field):
        return softmax(np.log(self.p) + self.x @ field)

    def score(self, out):
        return entropy(out) - entropy(self.p)

    def best_cover(self):
        # Restrict to decreasing covers. A finite within-pair Gaussian SNR
        # realizes any transfer strictly between 0 and the independent transfer.
        best = (0., None, None, 0., 0.)
        for i, a in enumerate(self.words):
            for j, b in enumerate(self.words):
                u, v = self.p[[i, j]]
                if u <= v or a | b != b:
                    continue
                if any(c != a and c != b and a | c == c and c | b == b for c in self.words):
                    continue
                d = min((u - v) / 2, u * v / (u + v))
                out = self.p.copy()
                out[i] -= d
                out[j] += d
                tangent = d * np.log(u / v)
                gain = self.score(out)
                assert abs(gain - tangent + rel_entr(out, self.p).sum()) < 2e-12
                if gain > best[0]:
                    best = gain, i, j, d, tangent
        return best


def words_for(code, n):
    return [a for a in range(1 << n) if code >> a & 1]


def fixtures():
    yield "twins8+1", Law([0, 255, 256, 511], [.36, .24, .24, .16])
    yield "late-chain", Law([0, 255, 511], [.7, .075, .225])
    yield "chain-.64", Law([0, 1, 3], [.64, .09, .27])
    # The small exact tag gadget in Lane A. Its product base is a geometry check.
    words, masses = [], []
    for row in product(range(2), repeat=5):
        x, z = row[:3], row[3:]
        bits = (*row, *(a | b for a in x for b in z))
        words.append(sum(v << i for i, v in enumerate(bits)))
        masses.append(np.prod([.395 if v else .605 for v in x]) *
                      np.prod([.002 if v else .998 for v in z]))
    yield "tag-3x2", Law(words, masses)
    m = .61089196495
    for q in (.68446366804, .85):
        b = m / q
        yield f"zero-live-{q}", Law([0, 1, 3], [m, b - m, 1 - b])
    yield "lift-projection", Law(list(range(4)), [.41, .21, .21, .17])
    all_tags = (1 << 96) - 1
    words, idx = [], 0
    for a, count in enumerate((41, 21, 21, 17)):
        words.append((all_tags << 2) | a)
        for _ in range(count - 1):
            words.append(((all_tags ^ (1 << idx)) << 2) | a)
            idx += 1
    assert len(set(words)) == 100 and idx == 96
    yield "full-lift", Law(words)
    for n, codes in [(3, [129, 131, 143, 235]), (4, [32769, 32837, 33023, 34959, 36352, 45841, 57523])]:
        for code in codes:
            yield f"family-{code}", Law(words_for(code, n), n=n)
    # Retained masks attaining minima in the archived signed ledgers.
    for n, code, mask in [(3,129,7), (3,143,4), (3,131,6), (4,32769,15),
                          (4,33023,7), (4,34959,12), (4,32837,9), (4,45841,2),
                          (4,36352,12), (4,57523,11)]:
        counts = {}
        active = [idx for idx in range(n) if mask >> idx & 1]
        for word in words_for(code, n):
            projected = sum(((word >> idx) & 1) << j for j,idx in enumerate(active))
            counts[projected] = counts.get(projected, 0) + 1
        yield f"retained-{code}-{mask}", Law(list(counts), list(counts.values()),len(active))
    for n, code in [(3, 13), (3, 65), (4, 57523)]:
        words = words_for(code, n)
        yield f"old-weighted-{code}", Law(words, [1 + (7*x+3) % 11 for x in words], n)


def metrics(law):
    _, groups, counts = np.unique(law.x.T, axis=0, return_inverse=True, return_counts=True)
    mult = counts[groups.ravel()]
    var = np.diag(law.cov)
    invvar = np.divide(1., var, out=np.zeros_like(var), where=var > 1e-14)
    eig, vec = np.linalg.eigh(law.cov)
    active = eig > 1e-12
    return [law.x / np.sqrt(mult), law.x * np.sqrt(invvar),
            (law.z @ vec[:, active]) / np.sqrt(eig[active])]


def gaussian(law, signal, seed, power, snr=1.):
    # Remove Gaussian directions orthogonal to all signal differences.
    u, s, _ = np.linalg.svd(signal - signal[0], full_matrices=False)
    signal = u[:, s > 1e-11] * s[s > 1e-11] * np.sqrt(snr)
    pts = qmc.Sobol(1 + signal.shape[1], scramble=True, seed=seed).random_base2(power)
    joint = np.zeros_like(law.join, dtype=float)
    offset = np.log(law.p) - (signal**2).sum(axis=1)/2
    for batch in np.array_split(pts, max(1, len(pts)//256)):
        ix = np.searchsorted(law.p.cumsum(), batch[:, 0])
        y = signal[ix] + ndtri(batch[:, 1:])
        post = softmax(y @ signal.T + offset, axis=1)
        joint += post.T @ post
    return law.union(joint / len(pts))


def kernel(law, signal):
    # Rejected iid partner proposals return the first arm, preserving both marginals.
    diff = signal[:, None, :] - signal[None, :, :]
    dist = np.einsum("abk,abk->ab", diff, diff)
    flow = (law.p[:, None] * law.p) * np.exp(-dist)
    return np.sum(flow * (np.log(law.p[:, None]) - np.log(law.p[law.join])))


def distinct(law):
    h1 = .4 * (np.arange(law.n) % 2 == 0)
    h2 = .7 * (np.arange(law.n) % 2 == 1)
    a, b = law.tilted(h1), law.tilted(h2)
    out = law.union(a[:, None] * b)
    return out, a, b, h1, h2


def mean_fit(law, out):
    # Newton in the identifiable affine span. Counting-measure Gibbs family.
    _, s, vt = np.linalg.svd(law.x - law.x[0], full_matrices=False)
    design = law.x @ vt[s > 1e-10].T
    target = out @ design
    field = np.zeros(design.shape[1])
    for _ in range(100):
        logits = design @ field
        fit = softmax(logits)
        centered = design - fit @ design
        moment = fit @ design - target
        if not len(moment) or np.max(abs(moment)) < 5e-12:
            break
        step = np.linalg.solve((centered.T * fit) @ centered, moment)
        scale = 1.
        while scale > 1e-8:
            new = field - scale * step
            if logsumexp(design @ new) - target @ new <= logsumexp(logits) - target @ field + 1e-14:
                break
            scale /= 2
        field -= scale * step
    err = max(abs((fit-out) @ law.x))
    assert err < 1e-9, err
    dual = target @ field - logsumexp(design @ field)
    gap = rel_entr(out, fit).sum()
    assert abs(dual + entropy(out) + gap) < 1e-8
    return gap, err


def gate():
    print("witness pmax iid best-cover i,j transfer tangent | distinct-tilt gain vs base | B3 dedup,invvar,white | static Gaussian gains same order [2 seeds, t=1]")
    for label, law in fixtures():
        out, a, b, h1, h2 = distinct(law)
        score, i, j, d, tangent = law.best_cover()
        sig = metrics(law)
        vals = [[law.score(gaussian(law, v, seed, 13)) for seed in (32, 71)] for v in sig]
        print(label, f"{max(law.m):.9f}", f"{law.score(law.union(np.outer(law.p,law.p))):.9f}",
              f"{score:.9f}", (i,j), f"{d:.8f} {tangent:.8f}", f"{law.score(out):.8f}",
              np.round([kernel(law, v) for v in sig],8), np.round(vals,6).tolist(), flush=True)
    tag_check()
    finite_bulk()
    parameters(.389105)
    parameters(.4)
    for p in (.389105, .4, .45):
        t = brentq(lambda t: scalar_union(p,t)-.5, 0, 100)
        print("twins calibrated total SNR and gain per logical bit",p,t,np.log(2)-entropy([p,1-p]))
    u,v=.7,.075
    d=min(u*v/(u+v),(u-v)/2)
    print("one late chain isolated from the full assembly, exact transfer and gain",
          d, entropy([u-d,v+d])-entropy([u,v]))


def census():
    for n in (3,4):
        rows = []
        for code, words in families(n):
            l = Law(words, n=n)
            out,a,b,h1,h2 = distinct(l)
            iid = l.union(np.outer(l.p,l.p))
            gaps = [mean_fit(l,q) for q in (iid,out)]
            residuals = [abs(entropy(out)-entropy(base)+rel_entr(out,base).sum()+
                             ((out-base)@l.x)@field) for base,field in ((a,h1),(b,h2))]
            rows.append([code,len(words),max(l.m),min(l.cov[np.triu_indices(n,1)]),
                         l.score(iid),l.score(out),gaps[0][0],gaps[1][0],
                         max(g[1] for g in gaps),max(residuals)])
        z=np.array(rows)
        assert len(z)=={3:121,4:4959}[n] and max(z[:,-1]) < 2e-13
        print("n,N,nonsingle,min-pmax(nonsingle)",n,len(z),sum(z[:,1]>1),min(z[z[:,1]>1,2]))
        for j,key in enumerate(["offdiag", "iid-gain","distinct-gain","iid-dual-gap","distinct-dual-gap","moment-error","balance-error"],3):
            print(key, "min/code max/code positive negative",
                  z[:,j].min(),int(z[z[:,j].argmin(),0]),z[:,j].max(),int(z[z[:,j].argmax(),0]),
                  sum(z[:,j]>1e-9),sum(z[:,j]<-1e-9))
        for code in ([129,143,235] if n==3 else [36352,57523]):
            print("archive", *z[z[:,0]==code][0])
    for name, l in fixtures():
        print("fixture-dual",name, *(mean_fit(l,q)[0] for q in
              (l.union(np.outer(l.p,l.p)), distinct(l)[0])))


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("mode",choices=("gate","census"))
    mode = ap.parse_args().mode
    (gate if mode=="gate" else census)()
