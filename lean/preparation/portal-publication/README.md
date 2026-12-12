# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bui’s conjectured exponential lower bound for strongly self-dependent coordinates

## Original statement

    For every system below and each coordinate $k$ whose strongly connected component is strongly self-dependent, does there exist a constant $a_k>0$, depending on the system and on $k$, such that
    
    $$
    g_k(n)\ge a_k\lambda_k^{\,n} \qquad \text{for every integer } n\ge 1?
    $$

## Source or original work

    Vuong Bui. Growth of bilinear maps II: Bounds and orders. arXiv preprint 2110.15060, version four (2024). Section Four, subsection One, printed page thirteen, the unnumbered conjecture immediately before Theorem Five.

## Definitions and assumptions

    Let $d\ge 1$ be an integer, let $s\in\mathbb R^d$ have strictly positive entries, and let $\ast$ be the bilinear map on $\mathbb R^d$ with coefficients $c^{(k)}_{ij}\ge 0$ given by
    $$
    (x\ast y)_k=\sum_{i=1}^d\sum_{j=1}^d c^{(k)}_{ij}x_i y_j.
    $$
    For each integer $n\ge 1$, place $s$ at every leaf of a rooted ordered full binary tree with $n$ leaves. At each internal vertex, apply $\ast$ to the left and right child values in that order. Let $g_k(n)$ be the maximum of the $k$-th root coordinate over all such trees. The coordinate growth rate is $\lambda_k=\lim_{n\to\infty} g_k(n)^{1/n}$, whose existence is established in Remark One of the paper.
    
    The dependency graph has the coordinates as vertices and an edge $u\to v$ if some $w$ satisfies $c^{(u)}_{vw}>0$ or $c^{(u)}_{wv}>0$. A strongly connected component $C$ is strongly self-dependent if there are $u,i,j\in C$ with $c^{(u)}_{ij}>0$. These three indices may coincide.
