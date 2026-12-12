# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone conjecture on rational generating functions for fixed pattern avoiders

## Original statement

    For every pattern $\sigma\in\{231,312\}$ and every integer $k>2$, the ordinary generating function
    $$
    F_\sigma^k(x)=\sum_{n\ge 0}\#\{\pi\in S_n:\pi\text{ avoids }\sigma,\ \theta^k(\pi)=\pi\}\,x^n
    $$
    is rational. Equivalently, for each such pair $(\sigma,k)$ there exist polynomials $P,Q\in\mathbb{Q}[x]$ with $Q(0)\ne 0$ and $Q(x)F_\sigma^k(x)=P(x)$ in $\mathbb{Q}[[x]]$.

## Source or original work

    Kassie Archer and Robert P. Laudone, Pattern avoidance and the fundamental bijection, arXiv version one (2024). The opening assertion of Conjecture 5.6 in Section 5, page 19. The definitions are in Section 2, page 2, and at the beginning of Section 5, page 15.

## Definitions and assumptions

    Let $S_n$ be the permutations of $\{1,\ldots,n\}$, with one empty permutation at $n=0$. A permutation $\pi$ avoids a pattern $\sigma$ if no three entries $\pi_{i_1},\pi_{i_2},\pi_{i_3}$ with $i_1<i_2<i_3$ are in the same relative order as $\sigma$.
    
    The fundamental bijection $\theta$ writes each cycle of $\pi$ with its largest entry first, orders the cycles by increasing largest entry, and concatenates the entries to obtain a new one-line permutation. The notation $\theta^k$ denotes $k$ successive applications of $\theta$. The condition $\theta^k(\pi)=\pi$ allows any least period dividing $k$. The avoidance condition is on the starting permutation $\pi$.

## Source attribution

Authors: Kassie Archer, Robert P. Laudone

Location: Section 5, page 19, opening assertion of Conjecture 5.6, read with the preceding paragraph. Definitions on page 2 in Section 2 and page 15 at the beginning of Section 5.

Kassie Archer and Robert P. Laudone proposed the general rationality conjecture in the first version of their paper in 2024.

Previous manuscript commit: `bbe4e717b16f95b2d9247d216a2e151da6b754c4`

## 中文题面

对每个模式 $\sigma\in\{231,312\}$ 和每个整数 $k>2$，普通生成函数
$$
F_\sigma^k(x)=\sum_{n\ge 0}\#\{\pi\in S_n:\pi\text{ 规避 }\sigma,\ \theta^k(\pi)=\pi\}\,x^n
$$
都是有理函数。等价地，对每一对这样的 $(\sigma,k)$，存在多项式 $P,Q\in\mathbb{Q}[x]$，使得 $Q(0)\ne 0$ 且 $Q(x)F_\sigma^k(x)=P(x)$ 在 $\mathbb{Q}[[x]]$ 中成立。
