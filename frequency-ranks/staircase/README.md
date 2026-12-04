# Sharp ranked frequencies on a fixed support

For a separating union-closed family with exactly $n=k-1+b$ support points and $M$ distinct rows, let $d$ be the kth largest degree, $m_k(n)$ the minimum of $d/M$, and $C=2^{k-1}$. For $b\ge2$ the chain construction attains $t=b/(C+b+1)$. At $b=1$ the exact value is $1/(C+1)$.

| Result | Range and conclusion | Verification |
|---|---|---|
| Theorem A | $b^2\le C+b+1$ implies $bM\le(C+b+1)d$ | Lean checks the counting lemma and the inequality, including $b=1$. Sharp for $b\ge2$. |
| Corollary B | $k\ge4$, $k+1\le n\le2k-1$ gives $m_k(n)=t$ | Lean inequalities (including the separate rank-four and rank-five theorems at their endpoints). The uniform attaining construction is proved on paper. |
| Theorem C | For $k\ge4$, $n\ge k+1$, put $z=\min(b,k)$. Then $m_k(n)\ge z/(C+z+1)$. Equality holds at $n=2k-1$. | Written proof using Das–Wu and finite estimates. For $k=4$, $n\ge8$, the proof uses the separate Lean fourth-frequency theorem. |
| Theorem A+ | The incidence bound with a minimal hitting set extends the chain range. At $n=2k$, $m_k(2k)=(k+1)/(C+k+2)$ for $k\ge6$. | Rank six uses a paper proof and finite estimates. For $k\ge7$ the inequality follows from Theorem A. Rank five is covered by the separate certificate below. |
| First strict improvement on the chain | $b^*(k)=\min\{b:m_k(k-1+b)<t\}\sim 2^{k-1}/(k-1)$ | Paper proof with finite rational certificates and independently reconstructed witnesses. |
| Rank five | $m_5(10)=6/23$, $m_5(11)=7/24$, $m_5(12)=8/25$, and $b^*(5)=9$. At $b=9$ a 29-row family gives $10/29<9/26$. | Written reduction, integer enumeration in C++17, and explicit families. An internal ChatGPT reviewer reproduced the enumeration separately. A second replay reproduced the tables and independently checked the $b=7$ outside count. |

These are grade B partial results. The internal ChatGPT reviews accepted A–C (with the rank-four dependency), A+, the asymptotic theorem and the rank-five proof. Lean coverage is specified above. At rank four, a concrete eight-point family gives $7/20<5/14$; [the degree-by-degree MILP evidence](rank-four-milp/README.md) supports equality, with the lower bound at solver level. The reviewed finite ranges at higher ranks are $12\le b^*(6)\le17$, $14\le b^*(7)\le31$, and $25\le b^*(8)\le60$.

[English manuscript v2](paper_stairs_v2.tex) · [Rank-five proof](rank-five/REPORT.md) · [Lean inequality](LemmaE.lean) · [Rank-specific Lean theorems](../third-fifth/README.md)

### Reproduce

From `frequency-ranks/fourth-rank/lean`, run `lake env lean ../../staircase/LemmaE.lean`. The manuscript gives the construction and the analytic estimates. Run the following from this directory, using Python 3.10 or later and a C++17 compiler.

~~~sh
python3 checks/check_witness_n8k4.py
(cd threshold && python3 lower_certificate.py && python3 verify_witnesses.py)
(cd rank-five && python3 certify.py | diff - certificate.tsv)
(cd rank-five && python3 verify_families.py | diff - witnesses.tsv)
~~~

Nagel posed the separating-family question. Das and Wu supply the general frequency and entropy inequalities. The separating-family count builds on Falgas-Ravry and Maßberg. The threshold proof uses Sawin's union-entropy bound and the finite rank-five proof uses Harris and Reimer. The bibliography in the manuscript identifies the inputs. Priority for the fixed-support refinements has not been established. [Nagel, Question 2.3](https://arxiv.org/abs/2208.03803) · [Das and Wu](https://arxiv.org/abs/2412.03862) · [Falgas-Ravry](https://arxiv.org/abs/1101.2589) · [Maßberg](https://arxiv.org/abs/1508.05718)

### Additional cases of the incidence bound

The A+ certificate extends the range beyond A at $k=5$, $b=5$, $k=6$, $b=7$, $k=7$, $9\le b\le11$, and $k=8$, $12\le b\le19$. The December 3 internal reviewer bounded the entropy cutoff with rational intervals in these cases (for example $\lfloor2^{B(t,6)}\rfloor=622$ at $b=7$). The replay script uses 60-place decimal arithmetic with an outward margin for this cutoff. The incidence calculation itself uses integers. The exact rational interval calculation for small-rank threshold lower bounds is in [lower_certificate.py](threshold/lower_certificate.py). [A+ replay](checks/check_chain_ext.py)

[Typeset manuscript v2 (PDF)](paper_stairs_v2.pdf)

### Rank six and the second term

The revised [English manuscript v3 (PDF)](paper_stairs_v3.pdf) and its [TeX source](paper_stairs_v3.tex) incorporate the reviewed rank-five proof and its 12-row certificate. The manuscript underwent an editorial read-through and was typeset from the public source. Its threshold table predates the following supplements.

- [Rank six](rank-six/README.md) gives the three exact frequencies on 14–16 points and $12\le b^*(6)\le17$.
- [The coefficient of the second term](second-term/README.md) gives $b^*(k)=C/h+3C\log_2(h)/h^2+O(C/h^2)$ for $h=k-1$ and $C=2^h$.
- [Independent unions of r samples](independent-samples/README.md) give lower bounds 74, 131 and 236 for ranks 10, 11 and 12.
