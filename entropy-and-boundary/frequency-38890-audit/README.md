# Independent interval audit of the 0.38890 candidate

The audit examines the two deletion passes, entropy accounting, rounding of forecast laws, local dual inequalities, exterior bounds and adversarial tests. The integer checker verifies 1,382,784 kernel pairs, 313 local dual leaves and 189 exterior leaves. It also checks that the original blocking example is removed by the second pass. The conclusion applies to this fixed certificate. [Full mathematical audit](REPORT.md) · [Checker](audit_verify.py) · [Candidate and provenance](../frequency-38890/README.md)

The original proof arithmetic uses Python Decimal. The independent checker uses scaled integers, rational interpolation, a logarithm series and integer square roots. Both implementations use the same mathematical input and certificate. The audit explains the requirements on the weighted local target, positive calibration parameters and the axis ranges. [Audit details](REPORT.md)

**Verification.** Grade C numerical-bound candidate with an independent mathematical and computational audit. Separate ChatGPT and external referee acceptance and a Lean formalization remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```
