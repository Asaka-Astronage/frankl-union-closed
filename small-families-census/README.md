# Census of small union-closed families and ranked frequency minima

An exhaustive enumeration of union-closed families on their actual support, up to isomorphism, for 4, 5 and 6 points. On 7 and 8 points it enumerates every family whose fourth-largest point count is at most 12, which contains all candidates for the sharp fourth-frequency bound 4/13. No new theorem is claimed here. The census reproduces known counts and independently confirms the equality structure of the [fourth-frequency theorem](../frequency-ranks/README.md).

## Positive controls

| Points | Classes / labelled families (empty set required), computed | Known |
|---:|---|---|
| 4 | 165 / 2,271 | 165 / 2,271 |
| 5 | 14,480 / 1,373,701 | 14,480 / 1,373,701 |
| 6 | 108,281,182 / 75,965,474,236 | 108,281,182 / 75,965,474,236 |

Known values: Brinkmann and Deklerck, Table 1. [J. Integer Seq. 21 (2018)](https://cs.uwaterloo.ca/journals/JIS/VOL21/Brinkmann/brink6.pdf#page=6). The minimum largest frequency is 1/2 on 4, 5 and 6 points, attained by power sets.

## Minimum ranked frequencies of separating families

The support is the union of the members. A family is separating when distinct points have distinct incidence vectors. Frequencies are computed with and without the empty member.

| Points | Range | Classes (separating) | Minimum $f_1, f_2, f_3, f_4$ |
|---:|---|---:|---|
| 4 | all | 165 (138) | 1/2, 4/9, 2/7, 1/9 |
| 5 | all | 14,480 (14,005) | 1/2, 8/17, 4/11, 2/11 |
| 6 | all | 108,281,182 (108,216,528) | 1/2, 16/33, 2/5, 1/4 |
| 7 | $c_4\le12$ | 297,131,849 (273,648,022) | 11/19, 11/21, 11/26, 4/13 |
| 8 | $c_4\le12$ | 4,066,988,783 (2,729,225,089) | 3/5, 6/11, 4/9, 7/20 |

Here $c_4$ is the fourth-largest point count. On 7 and 8 points the minima are within the stated band. A band value of $f_4$ at a given number of members is the minimum over all separating families with that number of members, because families outside the band have larger $c_4$.

- On 7 points, $f_4=4/13$ occurs only with 13 members, in exactly 10 isomorphism classes. All 10 have the form $2^H\cup\{H\cup A:A\in G\}$, with $|H|=3$ and $G$ a 5-member union-closed family on the other 4 points.
- On 8 points, no family in the band attains 4/13. The smallest band value is 7/20, with 20 members.

## Data and reproduction

[sweep.py](sweep.py) defines the enumeration (standard library only). [run_longrun.py](run_longrun.py) runs its tasks in parallel and resumes from saved state. [data/](data/) holds the final state of every task: counts and witnesses per number of members. Witness families are hexadecimal integers. Bit $A$ represents member $A$, and point 1 is the least significant bit of $A$.

~~~sh
python3 run_longrun.py . --workers 3 --hours 12
python3 run_longrun.py . --summary
~~~

The full run took about 1.5 hours with three worker processes.

[Four ambient labels, including unused labels: code and diagrams](four-labels/README.md)
