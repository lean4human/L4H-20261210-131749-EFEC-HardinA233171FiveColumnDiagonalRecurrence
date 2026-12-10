# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin's OEIS A233171 recurrence for five-column diagonal pair-exclusion arrays

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of admissible $n\times 5$ arrays defined below. Prove Hardin's empirical recurrence for every integer $n\geq 8$:
    
    $$\begin{aligned}a(n)={}&480a(n-1)-60416a(n-2)+1966080a(n-3)\\&+22020096a(n-4)-1845493760a(n-5)\\&+22548578304a(n-6)-68719476736a(n-7).\end{aligned}$$

## Source or original work

    R. H. Hardin, OEIS A233171 (2013), NAME, OFFSET and FORMULA (empirical recurrence), https://oeis.org/A233171.

## Definitions and assumptions

    The entries of each array lie in $\{0,1,2,3,4,5\}$. Index rows by $0,\ldots,n-1$ and columns by $0,\ldots,4$, and require the upper-left entry to be zero. A constrained pair of cells consists of horizontal neighbours $(i,j),(i,j+1)$, diagonal neighbours $(i,j),(i+1,j+1)$ or antidiagonal neighbours $(i,j+1),(i+1,j)$, with both cells inside the array. Their entries $u,v$ must satisfy $u\ne v$ and $u+v\ne 5$. Vertical neighbours are unrestricted. In row-major order (left to right within each row, then top to bottom), every occurrence of $2$, $3$ or $4$ must be preceded by a $1$, and every occurrence of $3$ must be preceded by a $2$. A colour may be absent. The count is of these normalized arrays. The indexing starts at $n=1$.
