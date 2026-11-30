# Frankl’s conjecture with at most seven minimal parents

Let $\mathcal F$ be a finite union-closed family with nonempty ground set $\bigcup\mathcal F$. If every member contains a common point, that point already has frequency one. Otherwise, for each ground-set element $x$ define its parent
$M_x=\bigcup\{A\in\mathcal F:x\notin A\}$.
Count distinct parents that are inclusion-minimal among the parents.

**Theorem.** If this count is at most seven, some element belongs to at least half of the members of $\mathcal F$. In the no-common-point case the proof gives an element with an inclusion-minimal parent. The size of the ground set and the number of members are unrestricted.

## Proof and verification

`Frankl.seven_kernel` in `KernelFrankl.lean` gives the conclusion in terms of the number of members omitting a point. `Frankl.seven_frequency_kernel` gives the frequency conclusion. The Lean proof reduces the seven-parent case to two finite propositional formulas and checks their derivations of the empty clause inside the Lean kernel. The final declarations use `propext`, `Classical.choice`, and `Quot.sound`. The source run rebuilt the kernel proof and also checked the two LRAT certificates separately. Human expert review is pending.

The arguments for up to six parents use the small-trace injection and averaging. The seven-parent argument also uses the injection from three members into their three pairwise unions and the compatibility of layers chosen at different thresholds. [Colbert’s optimal elements and the separate chain-length criterion](https://arxiv.org/abs/2412.18740v3)

The related work checked includes Colbert’s optimal elements, which correspond to the minimal-parent classes after identifying twins. His chain-length criterion uses a different restriction. The searches did not find an earlier theorem under this seven-parent hypothesis. Priority is undetermined, and Frankl’s conjecture remains open.

## Reproduction

Download [archive part aa](frankl-minimal-parents-7.zip.aa) and [archive part ab](frankl-minimal-parents-7.zip.ab), then join them in that order.

```sh
cat frankl-minimal-parents-7.zip.aa frankl-minimal-parents-7.zip.ab > frankl-minimal-parents-7.zip
unzip frankl-minimal-parents-7.zip
cd frankl-parents7
lake exe cache get
./verify.sh kernel
./verify.sh lrat
```

The package includes a human-readable proof, the Lean source and generators, the two compressed LRAT certificates, and the Python checker. Use Elan, Python 3, and Zstandard. The kernel replay generates several gigabytes of intermediate files and limits independent block checks to three processes. A full verification with the original wrapper took about 32 minutes on the research machine. Published checksums are appended below.

```text
5aea585fde5332f018cc88bf3502e20d1f9e6ad868f5e30dbbcf0cf20c86885d  frankl-minimal-parents-7.zip
db48e62b7635434c4e3ac4483e0b04e08c715ff1ab3e11c70b3922568c933c74  frankl-minimal-parents-7.zip.aa
ccacbe77ebd4ec5c82aefa1bcbd95d408fb7cd301309d2c2e99ceed8f5b2d271  frankl-minimal-parents-7.zip.ab
```
