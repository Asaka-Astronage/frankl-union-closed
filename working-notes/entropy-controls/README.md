# Equality in the union-prefix entropy inequality

For two independent uniform rows of a finite union-closed family, the Jensen loss at a coordinate vanishes exactly when the positive conditional absence rates are constant and their prefixes form a down-set within the trace family. This follows from strict concavity and union closure. The argument also gives a last-coordinate consequence for any point that can vary while all other coordinates stay fixed. [Definitions and proof](rigidity.md)

The exact rational equality test matched the structural criterion in 476,599 labeled family, order and position cases through four points, including 209,553 cases of equality. The published replay was independently run through three points. The four-point output is supplied from the full enumeration. The other two programs give floating-point controls for a two-state survival model and for a one-coordinate entropy ceiling in the staircase argument. They establish no new general frequency constant.

These are author working notes. A separate ChatGPT review, A/B/C grade and Lean formalization are unrecorded. The argument uses the entropy chain rule and Jensen equality. Priority is unconfirmed. [Galvin on entropy](https://arxiv.org/abs/1406.7872) · [Earlier multi-sample bounds](../../frequency-ranks/staircase/independent-samples/PROOF.md)

~~~sh
python3 -B rigidity_check.py 4
python3 -B survival_ce.py
python3 -B bstar_wall.py
~~~
