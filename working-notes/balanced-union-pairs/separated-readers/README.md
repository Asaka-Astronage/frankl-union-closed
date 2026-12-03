# Coordinates that distinguish the 00 rows

In the all-fair realization before adding the empty row, coordinates separated from both tags distinguish every 00 row. The converse cost for changing the realization uses the specified list whose words are nonfull in a positive proportion of positions, along with the stated small fibre excess and co-occurrence bound. With this list, removing near-tag columns forces a positive power of additional split traces outside it. The claim does not extend to arbitrary prescribed lists.

[Manuscript](PAPER.md) · [Columns](COLUMNS.md) · [Readers](READERS.md) · [Window](WINDOW.md)

**Verification.** The main claim under the hypotheses above passed internal ChatGPT mathematical review. The finite programs were rerun from the public sources. No Lean proof or individual A/B/C grade is recorded for these results. The earlier six-point graph check counts $2^{12}$ graphs with three fixed pairs and the twelve between-pair edges.

Priority for the specific extensions is unconfirmed. [Common lifts](../common-lifts/README.md) · [O’Donnell on Boolean functions](https://arxiv.org/abs/2105.10386)

## Reproduction

From this directory, use Python 3.10 or later.

~~~sh
python3 -B check_columns.py
python3 -B check_readers.py
python3 -B check_window.py
~~~
