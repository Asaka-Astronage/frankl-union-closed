# Independent checks of Θ(4) and Θ(5)

These programs were written without reading the certificate checkers in the parent directory. Their results were compared only afterwards.

- [theta_direct.py](theta_direct.py) computes $\Theta(n)$ for $n\le5$ directly from the definition. It branches on order relations between subset weights, using linear programming only to propose branches and dual vectors. Each leaf is closed by an exact integer max-flow certificate. For $n=5$ the tree has 13,567 nodes and 6,784 leaves, and every leaf closes, giving $\Theta(5)=16/31$. [Output](theta_direct.log)
- [check_cover.py](check_cover.py) replays the five-point cover [`../certificates/cover5.json`](../certificates/cover5.json). It regenerates all 1,385,551 nonempty union-closed families by gluing two four-point halves, recovers the 173 pivot orbits, and evaluates every leaf dual with integer arithmetic. All 16,338 leaves pass. [Output](check_cover.log)

~~~sh
python3 -B theta_direct.py 5        # needs NumPy and SciPy
python3 -B check_cover.py ../certificates/cover5.json
~~~
