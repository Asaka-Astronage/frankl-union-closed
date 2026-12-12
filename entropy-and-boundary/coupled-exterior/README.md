# Two coupled cuts and the exterior entropy payment

An explicit KL payment repairs the previously negative exterior test at omission rate 0.856. In the restricted zero/live calculation the fixed-schedule crossing lies between 0.38911583 and 0.38911585. A three-valued partial disclosure defeats the same low-price extension even at 0.38885. The larger decimal is a threshold for that restricted calculation. [Proofs and scope](REPORT.md) · [Earlier negative example](../coupled-record-audit/README.md) · [Subsequent all-law candidate](../frequency-38890/README.md)

The analysis builds on the [Yang–Zhang preprint](https://hexagonmath.org/2612.01098v1) and the [earlier two-cut certificate](../coupled-record-audit/TWO-CUTS.md).

**Verification.** These notes have grade B scope for analytic implications and special cases, and grade C scope for finite diagnostics. The source register records an independent computational replay. A separate ChatGPT manuscript referee decision, external peer review and a Lean formalization of these results remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy. The checker writes intermediate results and diagnostics locally.

```sh
REPLAY_ONLY=1 bash run.sh
```

This verifies the supplied prices and planes. To regenerate the numerical proposals as well, use REPLAY_ONLY=0.
