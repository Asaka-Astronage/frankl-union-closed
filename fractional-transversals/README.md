# Optimal fractional transversals can average below one half

On eight points there is a union-closed family with 111 rows (including the empty row) whose **unique** optimal normalized fractional transversal gives expected point frequency 55/111. Its fractional covering number is three. On four points an optimal strategy attains 16/33, refuting the version requiring the inequality for every optimum. The eight-point example also rules out the existence version.

Finite counterexamples, grade B in scope. An independent direct calculation checked the cover, dual packing and uniqueness in the eight-point example. A separate ChatGPT referee decision and a Lean proof are unrecorded. The additional structural arguments in the paper are working results. For related uses of transversals see Knill and the discussion of Polymath11 and Wang in the proof.

[Proof, constructions and literature](REPORT.md) · [Exact witness checker](counterexample.py) · [Independent eight-point check](my_counter8.py)

~~~sh
python3 counterexample.py
python3 my_counter8.py
python3 exact_universal.py
bash run.sh 4
~~~

The independent eight-point implementation and the four-point script use NumPy and SciPy to locate a dual solution and rational arithmetic to certify it. The last command replays the small-family census. Pass 6 for the full recorded search.
