# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.3 on infinitely many cycles and a divergent orbit

## Original statement

    Does there exist a set $S\subseteq P$ such that the same map $T_S$ has infinitely many distinct cycles and has a positive starting point $x_0\in P$ with $\displaystyle\lim_{n\to\infty}T_S^{n}(x_0)=+\infty$?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.3 under “Cycles,” printed and PDF p. 32. The parenthetical points to Remark 4.4 on pp. 18–19, whose final sentence leaves this case open. §1.1, Definition 1.1 and the paragraph beginning “An orbit of a map,” printed and PDF p. 2. The positive integer domain is introduced at the end of p. 1.

## Definitions and assumptions

    Let $P=\{1,2,3,\ldots\}$ be the positive integers. For $x\in P$, define the up and down steps $U,D\colon P\to P$. Each $S\subseteq P$ determines $T_S\colon P\to P$ as follows.
    $$
    U(x)=\left\lceil\frac{3x}{2}\right\rceil,\qquad
    D(x)=\left\lceil\frac{x}{2}\right\rceil.
    $$
    $$
    U(x)=x+\left\lceil\frac{x}{2}\right\rceil,\qquad
    D(x)=x-\left\lfloor\frac{x}{2}\right\rfloor.
    $$
    $$
    T_S(x)=
    \begin{cases}
    U(x) & x\in S,\\
    D(x) & x\notin S.
    \end{cases}
    $$
    Write $T_S^n$ for the $n$-fold iterate, with $T_S^0$ the identity. If $x\in P$ has least positive period $p$, so $T_S^p(x)=x$, its cycle is $(x,T_S(x),\ldots,T_S^{p-1}(x))$. Cycles are counted up to cyclic rotation. An orbit diverges when its values eventually exceed every finite bound.
