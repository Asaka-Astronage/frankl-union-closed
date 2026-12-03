# Entropy of independent unions and finite threshold bounds

For $r\ge2$, let $e$ be binary entropy and define $\tau_r$ by $(1-\tau_r)^r=\tau_r$. Among independent identically distributed $P_i\in[0,1]$ with mean at most $t\in(0,1)$ and positive expected entropy, the sharp multiplier for $\mathbb E e(1-\prod_i(1-P_i))/\mathbb E e(P_1)$ is
$$
\kappa_r(t)=\begin{cases}
e((1-t)^r)/e(t),& t\le\tau_r,\\
((1-t)/(1-\tau_r))^{r-1},&t\ge\tau_r .
\end{cases}
$$
The finite projection certificate gives $b^*(10)\ge74$, $b^*(11)\ge131$ and $b^*(12)\ge236$. The previous bounds were 72, 128 and 233. The same comparison gives the previous values at ranks 7–9.

Grade B. The paper proof and the new bounds passed an internal ChatGPT review, which reproduced the three finite values. A separately implemented rational logarithm enclosure agreed at the eight finite boundaries. There is no Lean proof of the new result. The proof uses Sawin’s variational argument and the stationary-point analysis in Ho’s proof of Theorem 1. Prior work on higher unions is discussed in the manuscript. [Sawin](https://arxiv.org/abs/2211.11504) · [Ho](https://arxiv.org/abs/2601.19327) · [Yuster](https://arxiv.org/abs/2302.12276)

[Proof and comparison tables](PROOF.md) · [Exact verifier](verify.py). Run python3 -B verify.py in this folder. The verifier uses the [existing rational certificate](../threshold/lower_certificate.py).
