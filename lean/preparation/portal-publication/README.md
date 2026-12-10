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

## Source attribution

Authors: Oleg Vasilyev

Location: §7, Question 7.3 under “Cycles,” printed and PDF p. 32. The parenthetical points to Remark 4.4 on pp. 18–19, whose final sentence leaves this case open.

Oleg Vasilyev posed Question 7.3 and established finite-cycle coexistence with divergent orbits in Remark 4.4. TrureTuring (The Omega Institute) answered Question 7.3 affirmatively in VasilyevCyclesAndDivergence.vasilyev_question73 at the cited commit. Its set gives divergence from 1 and infinitely many distinct positive cycles.

Previous manuscript commit: `d183517e28ad5f847d6c4e72a20025f8eddd4065`

## 中文题面

是否存在集合 $S\subseteq P$，使同一个映射 $T_S$ 同时有无限多个互异的周期，并且存在正整数起点 $x_0\in P$ 满足 $\displaystyle\lim_{n\to\infty}T_S^{n}(x_0)=+\infty$？

## 中文假设

令 $P=\{1,2,3,\ldots\}$ 为正整数集。对 $x\in P$，定义上升步与下降步 $U,D\colon P\to P$。每个 $S\subseteq P$ 按下式确定映射 $T_S\colon P\to P$。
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
记 $T_S^n$ 为 $n$ 次迭代，其中 $T_S^0$ 为恒等映射。如果 $x\in P$ 的最小正周期为 $p$，那么 $T_S^p(x)=x$，其周期为 $(x,T_S(x),\ldots,T_S^{p-1}(x))$。循环移位后的元组代表同一个周期。轨道发散是指其值最终超过任意有限界。
