# Integer S1 through nine points

For a nonempty union-closed family on $n$ coordinates, let $N$ be the number of rows, $W$ their total size, and $E$ the number of internal edges in the Boolean cube, counted once. The certificate extends the earlier eight-point computation to $n=9$ at every size. It gives

$$
W+E\ \ge\ (k+2)N-2^{k+1},\qquad k=\lfloor\log_2 N\rfloor .
$$

Unused coordinates are allowed. Adjoining a missing empty row to a family with $s$ singleton rows increases the left side by $s$. The increase of the right side is larger since $2^s-1\le N$. Thus the result applies with either convention. This finite inequality has open cases at higher dimensions. [Nine-point argument and certificate](CERTIFICATE.md) · [Eight-point calculation](../frankl_comb_p2_s1/README.md) · [Karpas's dense-family result](https://arxiv.org/abs/1708.01434)

For the normalized 84-row case the tie search uses a stricter pruning test. There are 4,018 equality orbits on nine available coordinates when unused ones are permitted. [Equality classification](EQUALITY.md) · [Independent count](equality_84.py)

**Verification.** Grade B finite computer-assisted result. A subsequent independent audit checked the coverage of the saved shards, outstanding indices and retries. For publication both ledger checks and the orbit-count script were rerun, and the order, pair-graph and joint input lists were regenerated and hash-checked. The original unrestricted search logged 160,614,625 visits, including restarts. The later checks did not traverse every search node again. A separate full ChatGPT manuscript review and Lean verification remain unrecorded. [Inequality ledger](n9_ledger.json) · [Tie ledger](n9_equality_ledger.json) · [Input digests](input_hashes.json)

Run the following from this directory with Python 3. The second command also needs a C++17 compiler and regenerates the three search inputs in a temporary directory.

```sh
bash reproduce.sh check
bash reproduce.sh inputs
```

For the full original searches, use a scratch copy and run `bash reproduce.sh nine` and `bash reproduce.sh equality`. These commands write the regenerated shard summaries in that copy.
