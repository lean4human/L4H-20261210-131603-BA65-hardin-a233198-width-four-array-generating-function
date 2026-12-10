# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker's empirical generating function for Hardin's width-four arrays (OEIS A233198)

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of arrays $f:\{0,\ldots,n-1\}\times\{0,1,2,3\}\to\{0,\ldots,7\}$ satisfying the following rules.
    
    - $f(0,0)=0$.
    - The pairs of cells $(i,j),(i,j+1)$, $(i,j),(i+1,j)$ and $(i,j+1),(i+1,j)$, whenever both cells lie in the array, have unequal colours whose sum is different from $7$.
    - In strict row-major order (increasing $4i+j$), every occurrence of a colour in $\{2,3,4,5,6\}$ requires an earlier occurrence of $1$, every occurrence of a colour in $\{3,4,5\}$ requires an earlier occurrence of $2$, and every occurrence of $4$ requires an earlier occurrence of $3$. Colours may be absent.
    
    Set $A(X)=\sum_{n\ge 1}a(n)X^n$ in $\mathbb Q[[X]]$. Prove Barker's empirical generating function
    
    $$A(X)=\frac{X(11-1760X+99328X^2-3080192X^3+55050240X^4-369098752X^5)}{(1-16X)(1-192X+10240X^2-278528X^3+4194304X^4)}.$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233198 (5 December 2013). Empirical generating function contributed by Colin Barker, 10 October 2018, FORMULA.

## Definitions and assumptions

    The width is exactly $4$ and heights are positive. Only the three listed bond directions are constrained by the adjacency rule. The series has zero constant coefficient (OEIS offset $1,1$), and the displayed denominator has constant coefficient $1$, so its inverse exists as a formal power series.
