# Finite role counts for the two-family line

Let `a=|A|`, `b=|B|`, and `D=A∨B`, where the operation takes all unions
of one member from each operand. Both families are union-closed and have
size at least two. On two disjoint copies of the ground set replace the
pair by `A×B` and `B×A`. Each new family has size `ab`, the mixed join
has size `|D|²`, and the maximum average point frequency stays equal to
λ. Thus it suffices to treat equal sizes, denoted by `s≥2`. Then
`r=log |D|/log s` is the original R and `0≤r≤2`.

Assume `4λ+r<3`. The proof constructs a finite union-closed family whose
maximum point frequency is strictly below one half. Choose rational
`0<z<1` as follows.

- If `r<1`, require `2/(3-r)<z` and `zλ<1/2`.
- If `r≥1`, require `1/[2(1-λ)]<z<2/(1+r)`.

The strict inequality on λ and r makes both intervals nonempty.
Take positive integers `c,j` such that `z=2c/n`, where `n=2c+j`.
Use n labels and one disjoint copy of the ground set for each
permutation of the labels. At that coordinate assign roles A, B, and
neutral, by applying the permutation to a fixed list of c A roles,
c B roles, and j neutral roles. The neutral family is the singleton
whose only set is empty when `r<1`, and the singleton whose only set is
the full ground set when `r≥1`.

For every nonempty subset S of labels, define its layer as the product,
over permutation coordinates, of the set of unions obtained by choosing
one set from each role represented in S. The join of layers S and T is
layer S∪T. An index shared by S and T may be used twice because each role
is union-closed. For the reverse inclusion, use the same member of every
shared role in both choices. Products preserve this identity coordinate
by coordinate. Pure layers have identical size P. The log of P divided
by `n! log s` is z. On any one coordinate the average of the pure-layer
point frequencies is at most `zλ` in the empty-padding case and
`1-z+zλ` in the full-padding case. Both are strictly below one half.

Write `p_k(b)=(b falling k)/(n falling k)` for the exact fraction of
permutations mapping a fixed k-subset into a specified b-subset.
This is also `choose(b,k)/choose(n,k)`.

## Mixed layers with empty padding

Let `k=|S|≥1`. Put `v=c+j`. The normalized log size of the layer is
`L_k=r+2(1-r)p_k(v)-(2-r)p_k(j)`. This counts the cases of no active
colour, exactly one colour, and both colours, with log sizes 0, 1,
and r in units of `log s`. In particular `L_1=z`.

For `1≤k<n`, the identity
`p_k(b)-p_{k+1}(b)=p_k(b)(n-b)/(n-k)` follows from the falling-product
recurrence. When the marked bucket is already exhausted both sides are
zero. Also `v p_k(j)≤j p_k(v)` since each additional falling-product
factor for j is at most the corresponding factor for v. Therefore
`L_k-L_{k+1} = [2c/(n-k)] [(1-r)p_k(v)-(2-r)p_k(j)] ≥0`.
At k=1 it is strict, since the choice of z says
`(2-r)j < (1-r)v`. Thus all mixed layers are smaller than P.

## Mixed layers with full padding

For k=2 exactly, the normalized log size is
`L_2 = [2c/n] [(c-1+cr)/(n-1)] < z`. A neutral role absorbs any other
roles. The numerator comes from ordered same-colour pairs (log size 1)
and ordered different-colour pairs (log size r). The strict inequality
uses `c(1+r)<n`. For k≥3 all nonabsorbed columns have log size at
most r, so `L_k≤r p_k(2c)≤r z^k≤r z³<z`. In the last step,
`rz<2-z` gives `rz²<(2-z)z≤1`.

## Removal of the multiset issue

Let Q be the largest mixed-layer size. We have Q<P. The intersection of
any two different pure layers lies in their mixed layer, since a common
member is its own union with itself. Take the t-fold Cartesian power of
each layer, on t disjoint copies of the entire ground set, and take the
ordinary union of these powered families. This is a union-closed
family of distinct sets, using the layer join rule. Its size is
`n P^t+O(Q^t)` by the pairwise intersection bound and the upper bounds
on all mixed layers. Its point counts differ from the sum of the
pure-layer point counts by `O(Q^t)`, with a constant uniform over
coordinates and t. Consequently for some finite t every point has
frequency below one half. P≥2 ensures that the family contains a
nonempty member.

The reverse implication takes A=B, so r=1 and the inequality gives a
point of frequency at least one half. A one-member nontrivial family
already has such a point.

## Optional restriction to distinct families

Starting with a Frankl counterexample, add the empty set if necessary
and call the resulting size m≥3. In its square, delete the empty set
and call the remaining family H. All points have frequency counts at
most m(m−1)/2. H has two distinct inclusion-minimal members U,V, since
a single minimum would be nonempty and force a point into every row.
Remove U from one copy of H and V from the other. The resulting two
families are distinct and union-closed, each of size `s=m²-2`.
Their cross-unions are exactly `H\{U,V}`, hence have size s−1.
At each point the sum of the two counts is at most m(m−1)<s.
Therefore λ<1/2 and r<1, which is a strict violation. The forward
implication already covers distinct families.
