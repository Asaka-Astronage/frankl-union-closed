# Fourth frequency on eight points: the solver evidence for 7/20

Let $M$ be the number of distinct sets of a separating union-closed family with support exactly eight. The minimum of the fourth largest degree divided by $M$ is denoted by $m_4(8)$. A 20-set family with fourth degree 7 gives $m_4(8)\le7/20$ exactly. The integer-programming calculations reported here support equality. The lower bound has solver evidence and no independently checkable infeasibility certificate. [Previously published witness](../checks/check_witness_n8k4.py) · [Rank-frequency problem and prior literature](../README.md)

**Model.** Introduce one binary variable $x_S$ for each of the 256 subsets, with $M=\sum_S x_S$. Require each point to occur and each pair of points to be distinguished by a selected set. For every incomparable pair $S,T$ require $x_S+x_T-x_{S\cup T}\le1$. Requiring the last five point degrees to be at most $d$ captures all families with fourth degree at most $d$, after permuting point labels. A strict improvement with actual fourth degree $d$ requires $M\ge\lfloor20d/7\rfloor+1$. Every actual degree is positive and $d\ge90$ already implies $d/M\ge90/256>7/20$.

| Degree bound | Saved output used |
|---|---|
| 1–4 | Infeasible with the degree bounds alone. |
| 5–43 | Solver reported optimal maximum $M$ at each degree. Direct rational arithmetic gives $d/M\ge7/20$, with equality at $d=7$. |
| 44–88 | Adding the strict-improvement size threshold gave infeasible at every degree. |
| 89 | The saved maximizing run reported $M=182$ as optimal. A strict improvement would require at least 255. |

The [degree table](solver-table.csv) retains the query and solver status for each row. A separate verifier reconstructs the strict-improvement model; the older maximization runs that hit time limits are unnecessary for this table. Status 0 is a reported optimum and status 2 is reported infeasibility. A time limit is inconclusive. The exact checks in the same program count the 20 sets, the union of every pair, the eight distinct nonempty incidence columns and the fourth degree, and check all table arithmetic. [Verification program](check.py)

Grade B for the previously documented finite upper-bound witness and grade C for this numerical lower-bound evidence. The rank-frequency manuscript has internal ChatGPT mathematical review; no dedicated ChatGPT review, Lean proof or independent certificate for this solver-derived minimum is recorded. At publication a separately written feasibility model was run on all 89 degrees with SciPy/HiGHS. It reported infeasible in 60 cases and a time limit in 29. Degrees 1, 7, 44 and 89 had a 120-second allowance and the other degrees eight seconds. The timed-out reruns supply no evidence beyond the older table. [Publication rerun by degree](replay-results.csv)

From this directory, run `python3 check.py` for the standard-library checks. With NumPy and SciPy installed, `python3 check.py 1 7 44 89 --seconds 120` reruns those strict-improvement queries. Additional degrees from 1 through 89 can be passed in the same way. A run that returns a time limit exits unsuccessfully.
