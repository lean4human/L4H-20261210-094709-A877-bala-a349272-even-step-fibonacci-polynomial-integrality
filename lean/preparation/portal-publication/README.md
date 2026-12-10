# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s integrality conjecture for even-step Fibonacci polynomial quotients

## Original statement

    Let $F_j(X)$ be the Fibonacci polynomials, defined by $F_0(X)=0$, $F_1(X)=1$, and $F_{j+2}(X)=XF_{j+1}(X)+F_j(X)$ for $j\ge 0$. For every positive even integer $m$ and every integer $n\ge 0$, set
    $$
    P_{m,n}(X)=\prod_{k=1}^{2n+1}F_{mk}(X),\qquad
    D_{m,n}(X)=\sum_{k=1}^{2n+1}F_{mk}(X).
    $$
    Bala conjectures that for every such pair $(m,n)$, $D_{m,n}\ne 0$ and there exists $H\in\mathbb Z[X]$ such that $P_{m,n}/D_{m,n}=H$ in $\mathbb Q(X)$.

## Source or original work

    Peter Bala. OEIS A349272, revision 13 (31 August 2023), second COMMENT (%C), opening “More generally, if F(n,x) denotes”. The first COMMENT fixes the positive even step m, and OFFSET (%O) gives the initial index 0. Bibliography key bala2021a349272.

## Definitions and assumptions

    Here $X$ is an indeterminate. The equality uses the inclusion $\mathbb Z[X]\hookrightarrow\mathbb Q(X)$, which sends each integer coefficient to the same rational number.
