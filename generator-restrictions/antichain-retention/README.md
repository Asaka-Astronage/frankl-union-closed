# Antichain generators in a restriction retaining half the rows

Suppose every element of a finite union-closed family with nonempty union occurs in strictly fewer than half its rows. Adjoin the empty set and keep all rows contained in a fixed set of points. If this retains at least half the enlarged family and its nonempty union-irreducible generators form an antichain of size $g$, the proposed proof gives strictly fewer than $2^{g-1}$ retained rows. There is no assumption that arbitrary union-irreducible generators form an antichain. [Proof and dependency list, §8](REPORT.md)

The proof treats the final two contact cases left in the companion notes. It uses the earlier allocation lemmas and obtains a minimum certified excess of 0.001680 bits in the new contact inequalities. For components with nested generators, §10 gives additional sufficient conditions. A separate proof in Note 47 treats restrictions with at most five generators per connected component. [Preceding reduction](../resampling-and-generators/onecontact.md) · [Five-generator result](../resampling-and-generators/after-gemini/47.md) · [Long’s prior degree-two argument](https://github.com/long-mathematics/frankl-union-closed-sets/tree/994880815ee4f4b3d89914a1dbd5e693a732693c/research/restrictions/degree-two)

**Verification.** Grade B scope for the restricted theorem and grade C for the finite comparisons. The argument incorporates unrefereed mathematical lemmas cited individually in §8. An independent session replayed the computation. The Python and C++ checks include exact rational bounds, 15,935 ternary-cube supports and over 2.38 million connected six-generator antichains. Twenty-three comparison outputs from the companion notes matched. A separate ChatGPT referee decision on the whole proof, external peer review and Lean verification remain unrecorded. [Saved replay](replay.log)

From this directory run the following with Python 3.10+ and a C++20 compiler. The sibling notes contain the 23 inputs. The runner accepts PYTHON and CXX to select the executables.

```sh
bash run.sh
```
