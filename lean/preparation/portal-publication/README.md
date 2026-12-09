# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Single-term formula for the complete homogeneous symmetric norm of a path (Bouthat–Chávez–Sheng, Remark 4.3)

## Original statement

    Let $P_n$ be the simple path on $n$ vertices and let $\lambda(P_n)$ be its adjacency eigenvalues counted with multiplicity. Let $X$ have the standard exponential distribution. Write $h_d$ for the complete homogeneous symmetric polynomial
    
    $$
    h_d(x_1,\ldots,x_n)=\sum_{1\le i_1\le\cdots\le i_d\le n} x_{i_1}\cdots x_{i_d}.
    $$
    
    Does the single-term formula from Remark 4.3 hold for every integer $n\ge 1$ and every even integer $d\ge 2$ with $d/2\le n+1$?
    
    $$
    \|P_n\|_{X,d}^{\,d}
    = h_d(\lambda(P_n))
    = \frac{n^2+n-d}{(n+d)(n+d+1)}\binom{n+d+1}{d/2}
    $$

## Source or original work

    Ludovick Bouthat, Ángel Chávez, and Sam Sheng, A general framework for inequalities on simple graphs, arXiv:2606.17356v1 (15 June 2026), DOI 10.48550/arXiv.2606.17356. §4.1, Remark 4.3, final displayed equality following “In particular, if n+1 ≥ d/2”, printed and PDF p. 18. The standard exponential norm is described in §4.1, equations (4.1)–(4.3), p. 17.

## Definitions and assumptions

    The adjacency matrix has entries $1$ for consecutive vertices and $0$ otherwise. Section 4.1 identifies the $d$-th power of the norm for $X$ with $h_d$ evaluated at the spectrum. The rational factor and the binomial coefficient are multiplied in $\mathbb R$. Since $d$ is even, $d/2$ is an integer. The condition includes $d/2=n+1$.
