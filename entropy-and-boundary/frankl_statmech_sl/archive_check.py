"""Read the supplied phase data, and test explicit completions of each phase."""

import os

for setting in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[setting] = "1"

import gzip
import json
import sys
from pathlib import Path

import numpy as np
from scipy.special import entr, ndtri, softmax
from scipy.stats import qmc


def entropy(p):
    return entr(np.clip(p, 0, 1)).sum(axis=-1)


def run(path):
    model = json.loads(gzip.decompress(path.read_bytes()))
    m = 1 - float(model["p"])
    phases = np.asarray(model["phases"], float)
    live, at_one = phases[:, :2].T / model["value_scale"]
    middle = (m - at_one) / (live - at_one)
    probs = np.column_stack((at_one, live - at_one, 1 - live))
    rates = np.column_stack((np.ones(len(live)), middle, np.zeros(len(live))))
    assert np.max(abs((probs * rates).sum(axis=1) - m)) < 1e-14
    # Use marker codes 00,01,11 for (1,q,0) omission, respectively.
    # Positive words are 000,001,101,111 (low two bits store the marker).
    weights = np.column_stack(
        (at_one, (live - at_one) * middle, (live - at_one) * (1 - middle), 1 - live)
    )
    words = np.array([0, 1, 5, 7])
    bits = (words[:, None] >> np.arange(3)) & 1
    joins = np.searchsorted(words, words[:, None] | words)
    unit = qmc.Sobol(4, scramble=True, seed=389).random_base2(8)
    noise = ndtri(unit[:, 1:])
    print("t=2, all high phases, fixed chain marker; 256-point common Sobol rule")
    signals, idx = np.unique(
        (bits[:, None] + bits).reshape(-1, 3), axis=0, return_inverse=True
    )
    groups = np.eye(len(signals))[idx.ravel()].reshape(4, 4, -1)

    def output(prior, values, arms):
        # Vectorized over 32 separate phase priors.
        src = (unit[None, :, 0, None] > prior.cumsum(axis=1)[:, None, :-1]).sum(axis=2)
        obs = 2 * values[src] + np.sqrt(2) * noise
        logs = np.log(prior, out=np.full_like(prior, -np.inf), where=prior > 0)
        post = softmax(
            obs @ values.T + logs[:, None, :] - (values**2).sum(axis=1), axis=2
        )
        if arms is not None:
            post = post @ arms
        joint = post.transpose(0, 2, 1) @ post / len(unit)
        joined = joint.reshape(len(prior), -1) @ np.eye(4)[joins.ravel()]
        return entropy(joined)

    margins = []
    for i in range(0, len(weights), 32):
        p = weights[i : i + 32]
        pair = p[:, :, None] * p[:, None, :]
        counts = np.einsum("bij,ijk->bki", pair, groups)
        pk = counts.sum(axis=2)
        arm = np.divide(
            counts, pk[:, :, None], out=np.zeros_like(counts), where=pk[:, :, None] > 0
        )
        a = output(p, bits, None)
        b = output(pk, signals, arm)
        marg = p @ bits
        margins.append(
            np.column_stack((a - entropy(p), b - entropy(p), np.max(marg, axis=1)))
        )
    vals = np.concatenate(margins)
    product = rates[:, :, None] * rates[:, None, :]
    fine = (
        (entr(product) + entr(1 - product)) * probs[:, :, None] * probs[:, None, :]
    ).sum(axis=(1, 2))
    fine -= ((entr(rates) + entr(1 - rates)) * probs).sum(axis=1)
    print("phases, three atoms", len(vals), sum(at_one > 0))
    print("min/max A, B, max occurrence", vals.min(axis=0), vals.max(axis=0))
    print("exact independent fine-score range", min(fine), max(fine))
    assert np.all(np.isfinite(vals)) and len(vals) == 18550


if __name__ == "__main__":
    default = (
        Path(__file__).resolve().parents[2]
        / "pair-and-boundary/yang-zhang/cap-equal-s005.json.gz"
    )
    run(Path(sys.argv[1]) if len(sys.argv) > 1 else default)
