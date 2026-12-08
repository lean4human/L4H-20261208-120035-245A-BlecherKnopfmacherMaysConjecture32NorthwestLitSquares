# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Blecher, Knopfmacher and Mays’s Conjecture 32 on northwest illumination of integer compositions

## Original statement

    For each positive integer $n$, place the parts of each ordered composition of $n$ into positive integers in consecutive columns on a common baseline. A part of size $h$ gives a column of $h$ stacked unit squares. A square is lit if at least two distinct real points on its boundary are visible from the northwest. Let $G_n$ count the lit squares over all these compositions, and let $T_n=n\,2^{n-1}$ count all squares over the same compositions. Prove that $\lim_{n\to\infty}G_n/T_n=3/8$. Equivalently, the expected lit fraction in a uniformly chosen composition of $n$ tends to $3/8$.

## Source or original work

    Aubrey Blecher, Arnold Knopfmacher, and Michael Mays. Casting light on integer compositions. Aequationes Mathematicae 99(1) (2025), 155–173. First published online 21 June 2024. DOI 10.1007/s00010-024-01094-w. Conjecture 32 appears in §7, p. 172. Section 3, p. 161, defines the square-cell illumination rule. Theorem 7 and equation (11), p. 163, identify the generating function for the total lit-square count at each weight.

## Definitions and assumptions

    The order of the parts matters and every ordered composition of weight $n\ge 1$ is counted once. From a boundary point $(x,y)$, trace the ray $(x-t,y+t)$ for real $t>0$, with height increasing upward. The point is visible if the ray never enters the interior of any occupied unit square in the same composition. Touching a boundary alone leaves the ray clear. Lean indexes the positive weights by $n=m+1$, where $m\in\mathbb{N}$.
