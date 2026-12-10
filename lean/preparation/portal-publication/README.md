# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Effective fixed-width error bound for rectangle partitions (Gajdzica–Visser–Zakarczemny–Żmija, §6(1))

## Original statement

    Prove the following quantitative bound for the fixed-width convergence in §6(1). For every integer $m\ge 1$, there exist a real constant $C_m>0$ and an integer $N_m\ge m$ such that for every integer $n\ge N_m$,
    
    $$0\le 1-\frac{p(m,n)}{U_m(mn)}\le \frac{C_m\log(2n)}{\sqrt n}.$$

## Source or original work

    Krystian Gajdzica, Robin Visser, Maciej Zakarczemny, and Błażej Żmija, Asymptotics for the Rectangle and Box Partition Functions, arXiv:2611.37813v1, 27 November 2026. DOI 10.48550/arXiv.2611.37813. §6(1), first clause, printed p. 16 (PDF p. 16). Fixed-width bound registered for the rate of p(m,n)/U_m(mn) → 1.

## Definitions and assumptions

    Let $1\le m\le n$ be integers. Let $p(m,n)$ count the multisets of rectangles with positive integer side lengths that admit an axis-parallel tiling of an $m\times n$ rectangle. The two orientations of a piece have the same type. Each multiset is counted once, regardless of the number of tilings that realize it. Let $U_m(A)$ count multisets of types $(a,c)$ with $1\le a\le m$ and $a\le c$ whose total area is $A$. There is no bound $c\le n$ in this relaxed count, and its multisets need not tile the host.
