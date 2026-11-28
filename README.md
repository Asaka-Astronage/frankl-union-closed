# Two finite cases of Frankl’s union-closed sets conjecture

Let `F` be a finite union-closed family containing a nonempty set. Both results assert that some element belongs to at least half of the members of `F`.

| Result | Scope |
| --- | --- |
| **13 elements** | The union of the members contains at most 13 elements. The number of members is unrestricted. |
| **68 sets** | The family has at most 68 members. The size of the union is unrestricted. Count the empty set if it belongs to the family. |

These AI-assisted research preprints give computer-assisted proofs. Each package contains the manuscript, exact integer certificates, reproduction commands, and an independently written checker. The 68-set proof uses the 13-element result. The full arguments include mathematical reductions and published inputs. They remain open for external review.

## Prior work on the 13- and 14-element cases

Koňařík and Teska reported in 2025 that Frankl’s conjecture holds for arbitrary finite union-closed families on ground sets of at most 14 elements, covering both the 13- and 14-element cases. Koňařík’s 2024 bachelor’s thesis records this as joint work with Jana Chrastinová, Adam Kabela, and Jakub Teska. Our 13- and 14-element packages are independently developed proofs with integer certificates and checking code. [2025 article, pp. 6–9](https://www.dml.cz/bitstream/handle/10338.dmlcz/152929/PokrokyMFA_70-2025-1_1.pdf#page=7) · [2024 thesis record](https://dspace.zcu.cz/items/603f1fe0-eb71-4a91-b6e5-be0af5d82396/full)

The [14-element proof package and verification materials](RESEARCH-2026-11-28.md) are available in the research update.

## Downloads

- [At most 13 elements](frankl-13-publication.zip) includes an English proof overview and the full Japanese manuscript.
- [At most 68 sets](frankl-68-publication.zip) includes an English proof outline and the full Japanese manuscript.

Download and extract the relevant ZIP. Run the commands in its README from the extracted directory. The Python checkers use the Python 3.10+ standard library. The additional local-inequality audit in the 13-element package uses a C++20 compiler.

| Archive | SHA-256 |
| --- | --- |
| `frankl-13-publication.zip` | `32abbff14dc3efe5a25f8c0d15c69dd388be696de31636e834dac5c03ead70e6` |
| `frankl-68-publication.zip` | `21d125a6a49332ebec2892e182022ce3c6d2be7daa60898cb567a17d18ed6a08` |

## Related work

- Vučković and Živković proved the conjecture for ground sets of at most 12 elements. [Paper](https://ipsitransactions.org/journals/papers/tir/2017jan/fullPaper.pdf)
- Albanese treated rotation-invariant families on 13 elements. [Repository](https://github.com/simone-albanese/frankl-cyclic-sat)
- Bhattacharjee and Bhattacharya treated families with at most 54 members. [Preprint](https://zenodo.org/records/23645724)

AI tools contributed to the arguments, certificates, checking, and writing. The two checkers were developed separately and replay the certificates with exact arithmetic.
