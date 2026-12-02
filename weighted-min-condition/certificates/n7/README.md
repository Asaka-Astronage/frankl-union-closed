# Seven-point certificate

For weights satisfying the minimum condition with zero weight on the empty set and positive total weight, every seven-point system has a point of weighted frequency at least one half. The proof partitions weights by the maximum-weight set of each size and uses comparison trees with nonnegative integer dual vectors at their leaves. [Definitions and proof](../../note.md#2-the-half-frequency-threshold-on-small-ground-sets)

## Replay

From this directory, use Python 3 and a C++17 compiler with unsigned 128-bit integer support.

~~~sh
clang++ -O3 -std=c++17 verify7.cpp -o verify7
python3 -B check_rank_certificate.py cover7.gz ./verify7 --jobs 2
~~~

The driver checks the root sizes and orbit coverage by Burnside's lemma before invoking the integer verifier. It then checks both branches and every leaf of every tree. The expected counts are 8,535 tuple orbits, 34,140 roots, 289,758 total nodes and 161,949 leaves, with maximum depth 63. The compressed certificate's SHA-256 is `9917d3d33481a8611132616b4942bd43fa86f6a2d69c725e1de907c781071f51`. [Certificate](cover7.gz) · [Orbit audit](rank_audit.py) · [Integer verifier](verify7.cpp)

The second implementation enumerates the root orbits independently. Its leaf checker uses minimum-cost closure and branches when a minimizing candidate violates union closure. This full second replay is substantially slower.

~~~sh
clang++ -O3 -std=c++17 roots_cover.cpp -o roots_cover
gzip -dc cover7.gz | ./roots_cover
clang++ -O3 -std=c++17 leafcut7.cpp -o leafcut7
gzip -dc cover7.gz | ./leafcut7 0 1
~~~

Check that the orbit audit reports `orbits 8535` and `missing 0`. The leaf checker should report `OK` with 34,140 roots and 161,949 leaves. [Independent orbit enumerator](roots_cover.cpp) · [Independent leaf checker](leafcut7.cpp)

## Regenerate

Use the supplied generation modes to reconstruct the roots and find proofs. Run the replay on the resulting archive. The proof search can take substantially longer than replay.

~~~sh
work=$(mktemp -d)
clang++ -O3 -std=c++17 proof7.cpp -o "$work/proof7"
python3 -B rank_cases.py > "$work/roots"
python3 -B rank_audit.py < "$work/roots"
python3 -B rank_run.py build "$work/roots" "$work/trees" "$work/proof7" --jobs 2 --modes rank_modes.txt
python3 -B rank_run.py pack "$work/roots" "$work/trees" "$work/rebuilt.gz"
python3 -B check_rank_certificate.py "$work/rebuilt.gz" ./verify7 --jobs 2
~~~
