# Frequencies for cyclic three-point generators

Take all translates of {0,1,a} modulo n and form all unions, including the empty union. The scripts compare enumeration of finite cycles with a transfer-matrix estimate for the limiting frequency of a point. The resulting values near 0.65 apply to the tested offsets. No bound uniform in a is claimed. Numerical observation (grade C in scope), with no recorded ChatGPT review or Lean proof. This calculation does not establish priority for the transfer-matrix method.

Run python3 tm.py 2 for the dense calculation and finite enumerations, or python3 tm2.py 2 3 for the sparse implementation. The programs use NumPy and SciPy.
