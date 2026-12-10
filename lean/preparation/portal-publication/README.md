# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    EF1 under individual matroid constraints (Anholcer–Bartkowiak–Bosek–Grytczuk Conjecture 4)

## Original statement

    Let $E$ be a finite set of indivisible items and let $n\ge 1$ be the number of agents. For each $i\in\{1,\ldots,n\}$, let $M_i$ be a matroid on the same ground set $E$ with chromatic number $\chi(M_i)\le n$. Give each agent $i$ a nonnegative additive valuation $v_i$ on subsets of $E$.
    
    A feasible allocation $(X_1,\ldots,X_n)$ consists of pairwise disjoint, possibly empty bundles with union $E$, where $X_i$ is independent in $M_i$ for every $i$. The conjecture asserts that a feasible EF1 allocation exists in each of the following two settings. The allocations may differ.
    
    - For goods, for every pair $i,j$, either $X_j=\varnothing$ or there exists $g\in X_j$ such that $v_i(X_i)\ge v_i(X_j\setminus\{g\})$.
    - For chores, for every pair $i\ne j$, either $X_i=\varnothing$ or there exists $c\in X_i$ such that $v_i(X_i\setminus\{c\})\le v_i(X_j)$.

## Source or original work

    Marcin Anholcer, Maciej Bartkowiak, Bartłomiej Bosek, and Jarosław Grytczuk, “Epistemic fair division of independence structures,” arXiv:2606.11494v1 (9 June 2026). §5, “Final remarks,” Conjecture 4, printed and PDF p. 21, opening paragraph.

## Definitions and assumptions

    The chromatic number $\chi(M)$ is the least number of independent parts in a partition of the whole ground set, with $\chi(M)=\infty$ if no such partition exists. Each $v_i$ is given by arbitrary weights $w_i(e)\in\mathbb{R}_{\ge 0}$ and satisfies $v_i(S)=\sum_{e\in S}w_i(e)$.
