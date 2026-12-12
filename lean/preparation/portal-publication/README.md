# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bounding the preperiod of payoff discrepancies in subtraction games

## Original statement

    Give a function $B\colon\mathbb{N}\to\mathbb{N}$ that bounds the preperiod length of the payoff discrepancy in terms of the largest allowed subtraction. Specifically, for every ruleset $S$ with $M=\max S$, show that there are a heap size $n\le B(M)$ and a positive integer $p$ such that
    $$
    \Delta_S(h+p)=\Delta_S(h)\qquad\text{for every heap size }h\ge n.
    $$
    The preperiod length is the least index from which the two coordinates of the discrepancy repeat with a common positive period.

## Source or original work

    Anjali Bhagat, Tanmay Kulkarni, Urban Larsson, and Divya Murali. Tie-breaking in self interest cumulative subtraction games. arXiv version two, 2026. Section Six, Problem Three, page thirteen. See Section One, subsection One, page three for the discrepancy, and Definition Two on pages four and five for the outcome.

## Definitions and assumptions

    Let $S$ be a nonempty finite set of positive integers. Two players alternately remove a number of pebbles in $S$ from a heap of size $h\in\mathbb{N}$, with a move legal only if it leaves a nonnegative heap size. Each player keeps the pebbles they remove.
    
    For each of the two settings $X\in\{\mathrm{FvF},\mathrm{AvA}\}$, write $o_X(h)$ for the ordered pair of additional payoffs under backward induction, with the mover's payoff first. If no move is legal, the pair is $(0,0)$. If removing $s$ leads to the pair $(a,b)=o_X(h-s)$ with the next mover first, the candidate pair at $h$ is $(s+b,a)$. The mover maximizes their own payoff. Among tied moves, they maximize the other player's payoff in $\mathrm{FvF}$ and minimize it in $\mathrm{AvA}$. Both players use the convention specified by the setting throughout play. The signed discrepancy is the coordinatewise difference
    $$
    \Delta_S(h)=o_{\mathrm{AvA}}(h)-o_{\mathrm{FvF}}(h)\in\mathbb{Z}^{2}.
    $$

## Source attribution

Authors: Anjali Bhagat, Tanmay Kulkarni, Urban Larsson, Divya Murali

Location: Section Six, Problem Three, page thirteen. See Section One, subsection One, page three for the discrepancy, and Definition Two on pages four and five for the outcome.

The four authors pose the preperiod bound question and provide the discrepancy and backward induction definitions used in the target.

Previous manuscript commit: `0096811c46dbab67310e660ba5f0e14f77ed99aa`

## 中文题面

给出函数 $B\colon\mathbb{N}\to\mathbb{N}$，以最大允许取数为参数，界定收益差的前周期长度。具体而言，对每个减法规则集 $S$，令 $M=\max S$，证明存在堆大小 $n\le B(M)$ 和正整数 $p$，使得
$$
\Delta_S(h+p)=\Delta_S(h)\qquad\text{对所有堆大小 }h\ge n\text{ 成立。}
$$
前周期长度是收益差的两个坐标开始按同一个正周期重复的最小下标。
