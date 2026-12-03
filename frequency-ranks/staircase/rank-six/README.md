# Rank six on 14, 15 and 16 points

For separating union-closed families whose support is exactly the indicated size,
$$
m_6(14)=3/14,\quad m_6(15)=10/43,\quad m_6(16)=1/4.
$$
Together with earlier cases and a 53-row witness at $b=17$, these give $12\le b^*(6)\le17$. The exact threshold remains open. The $b=12$ rows of the certificate describe a partial computation.

**Verification.** Grade B, written proof and exact integer enumeration. An internal ChatGPT reviewer reran all 6,016,824 representatives in the hardest branch at $b=11$, checked the elimination of the 1,036 two-point survivors, and independently reconstructed selected candidate and symmetry counts. The research lead replayed the 30 profile rows and three restoration rows used in the bound. There is no Lean proof of the new rank-six reduction. Harris and Reimer supply the correlation and average-size inequalities. The normalization and restoration arguments build on the adjacent [rank-five proof](../rank-five/REPORT.md).

[Proof and related second-term lower bound](PROOF.md) · [Profile counts](profiles.tsv) · [Restoration counts](restoration.tsv) · [Witness table](families.tsv)

With Python 3.10+ and a C++17 compiler, run from this directory.

~~~sh
python3 -B certify.py --scope bound --jobs 2
python3 -B crosscheck.py | diff - families.tsv
~~~

The first command compares the proof rows with the saved integer tables. The second rebuilds the witnesses and independently checks the $b=10$ case.
