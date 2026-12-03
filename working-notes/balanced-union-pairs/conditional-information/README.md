# Information in the representative word

For a Boolean 00 cell of rank $k$, in the critical range the two-arm average of $k-H(I_C\mid X_{C,T})$ is at least $(2/267-o(1))\log_2 a$, with $I_C$ the representative word and $T$ all remaining data points. The same lower bound holds for mutual information if the whole word has entropy deficit $k-H(I_C)=o(\log a)$ in each arm. The pointwise overlap count fixes one reading order per arm for all coordinates.

[Manuscript](PAPER.md) · [Proof](PROOF.md) · [Finite obstructions](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the hypotheses above. No individual A/B/C grade or Lean formalization is recorded. Three programs reproduced the saved outputs. On three data points, the conditional inequality was tested on 2,368 eligible pairs and the order-dependent overlap on 11,248 cases. Uniform one-point marginals alone do not make the representative word close to uniform.

The proofs use earlier entropy and projection inequalities. Priority for the specific results is unconfirmed. [Ahlswede and Daykin](https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/ahlswede_daykin.pdf) · [Earlier multi-sample lemma](../../../frequency-ranks/staircase/independent-samples/PROOF.md)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_cuts.py
python3 -B check_model.py
python3 -B check_transfer.py
~~~
