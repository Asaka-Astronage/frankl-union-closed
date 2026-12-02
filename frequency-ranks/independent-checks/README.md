# Independent enumeration of the equality cases

[ranks.cpp](ranks.cpp) recounts the extremal families for the sharp ranked-frequency bounds by a direct search over nonempty traces on the low points. It was written without reading the existing equality code. Its labelled families were compared with the published representatives only afterwards, with empty symmetric difference.

| Bound | Support | Members | Labelled families with fixed head | Isomorphism classes |
|---|---:|---:|---:|---:|
| $f_4=4/13$ | 7 | 13 | 137 | 10 |
| $f_5=5/22$ | 9 | 22 | 2,696 | 38 |
| $f_5=4/21$ (support 8) | 8 | 21 | 137 | 10 |

~~~sh
clang++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > ranks.log
~~~

[Saved output](ranks.log)
