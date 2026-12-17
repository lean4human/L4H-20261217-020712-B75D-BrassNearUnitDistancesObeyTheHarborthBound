# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Brass’s conjecture on near-unit distances and the planar contact bound

## Original statement

    There exists a real number $\varepsilon>0$ such that, for every integer $n\ge 2$ and every set $S\subset\mathbb{R}^2$ of exactly $n$ points with minimum Euclidean distance exactly $1$, the number of unordered pairs $\{x,y\}\subset S$ with $x\ne y$ and $d(x,y)<1+\varepsilon$ is at most
    $$
    \left\lfloor 3n-\sqrt{12n-3}\right\rfloor.
    $$
    
    The same $\varepsilon$ works for every $n$ and every such $S$. The Lean target counts ordered index pairs. Each qualifying unordered pair gives exactly two ordered pairs, $(x,y)$ and $(y,x)$, because the points are distinct and Euclidean distance is symmetric. Its bound is therefore $2\left\lfloor 3n-\sqrt{12n-3}\right\rfloor$, with the floor taken before doubling.

## Source or original work

    Peter Brass, William O. J. Moser, and János Pach, Research Problems in Discrete Geometry, Springer (2005). Distance Problems, §5.7 Frequent Small Distances and Touching Pairs, printed p. 225, Conjecture 6 (Brass). See printed p. 222 for the touching-pair convention.

## Definitions and assumptions

    The distance $d$ is the usual Euclidean distance on $\mathbb{R}^2$. Minimum distance exactly $1$ means $d(x,y)\ge 1$ for all distinct $x,y\in S$, and there exist distinct $x,y\in S$ with $d(x,y)=1$.
