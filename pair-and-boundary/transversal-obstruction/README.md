# A minimum transversal with three bad pairs

A union-closed family of 35 rows on eight points has a minimum transversal of size three. The three pairs inside it miss 9, 9 and 10 rows. A pair outside it misses only two. Thus restricting the quarter-avoidance search to a specified minimum transversal can fail even when the global bound holds.

Run `python3 check_35.py` to construct the rows, check every union and count the omissions for all 28 pairs. Removing the empty row from the avoidance counts tests the transversal number. [Complete construction](check_35.py)

The accompanying enumerator supplies additional finite trace counts and examples. Run `python3 verify.py` and compare the printed JSON with the saved output. The finite witness has a second direct check at publication. The general conjecture and the minimum possible size of such an example are outside this certificate. No formal A/B/C grade, Lean verification or independent ChatGPT web review is recorded. [Enumeration](verify.py) · [Expected counts](checks.json) · [Prior work](../prior-work/README.md)

The optional SAT calculations test 18 finite instances used in the proposed minimality argument. Run `python3 upper_min.py` in this directory with CaDiCaL and Kissat on PATH. Both solvers must return UNSAT. The finite solver results alone do not verify the general reduction. [Instance generator](upper_min.py) · [Recorded results](upper_min.json)
