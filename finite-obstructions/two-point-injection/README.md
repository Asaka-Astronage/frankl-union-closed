# A 343-member obstruction to upward injections

Take the orbit of $\{1,3,4,5,7,9\}$ under $x\mapsto ax+b$ on $\mathbb Z/11$, with $a$ a nonzero square. Close the 55 generators under union and include the empty set. All eleven points occur in 236 of the 343 sets. For every tag $T$ of one or two points, there is no injection from the members avoiding $T$ into the members containing $T$ that sends each member to a superset. For a singleton, 22 source rows together have just 21 neighbours. For a pair, 11 rows have just 10. This refutes the upward-injection strengthening. All the points of this family satisfy Frankl's frequency bound.

The verifier constructs the orbit, checks every union and degree, reads explicit Hall witnesses and computes their neighbours, and tests the neighbourhoods on all 11 singleton tags and 55 unordered pairs. The point list encodes each set as an integer bitmask. The finite counterexample received a separate computational recount. No formal A/B/C grade, ChatGPT paper review or Lean proof was recorded. Enumeration on $n=3,4,5$ found no obstruction among 45, 2,271 and 1,373,701 labelled union-closed families containing the empty set and using every point. Finite random tests on 292 affine orbit families on 7, 11, 13, 17 and 19 points found no failure of the up-set inequality below. Priority is unconfirmed.

**A conditional consequence of the monotone-weight theorem.** Assume the full Frankl conjecture. The equivalent weighted statement supplies a probability vector $p$ on the nonempty support such that every nonempty up-set $G$ of the family has mean $p(A)$ at least $1/2$. For a point-transitive family, each translate of $p$ is again such a certificate. Averaging over the automorphism group gives the uniform vector. Hence every such $G$ has mean cardinality at least $n/2$. This deduction uses Estereg's weighted equivalence. Aaronson, Ellis and Leader studied orbit-generated transitive families. [Weighted equivalence and its Lean development](../../monotone-weights/README.md) · [Aaronson, Ellis and Leader](https://arxiv.org/abs/2010.08795)

The local-minimum enumeration uses one-row additions and deletions, retaining union closure and the same support. On four points there are 4,541 labelled families in its convention and some local minima have maximum frequency $2/3$. The tests on point-transitive families do not settle the conditional claim without the Frankl assumption.

~~~sh
python3 -B cex343.py
python3 -B exh.py 4
python3 -B zoo.py
python3 -B utrans.py 1 11 10 500
python3 -B localmin.py 4
~~~

**Another failed frequency test.** In the pentagon family $\{\varnothing,\{1\},\{1,2\},\{3\},\{1,2,3\}\}$, sample a nonmaximal member uniformly, then one of its upper covers uniformly, and average the frequencies of the points added by the cover. The point frequencies are $(3/5,2/5,2/5)$. The four conditional averages at $\varnothing,\{1\},\{1,2\},\{3\}$ are $1/2,2/5,2/5,1/2$. Their mean is $9/20$, refuting the proposed lower bound of $1/2$.
