# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer et al.’s Padovan conjecture for 4132-avoiding cyclic permutations with circular 1324 avoidance

## Original statement

    Let $A_n^\circ(4132;1324)$ be the set of single $n$-cycles on $\{1,\ldots,n\}$ whose one-line form avoids $4132$ and whose cycle word avoids $1324$ in every cyclic rotation. Let $P_m$ be the Padovan sequence in the indexing of OEIS A000931. Prove that for every integer $n\ge 1$,
    
    $$\left|A_n^\circ(4132;1324)\right|=P_{3n}.$$

## Source or original work

    Kassie Archer, Ethan Borsh, Jensen Bridges, Christina Graves, and Millie Jeske posed this conjecture in §4, p. 15, of “Pattern-restricted cyclic permutations with a pattern-restricted cycle form” (arXiv:2408.15000v1, August 27, 2024).

## Definitions and assumptions

    A word avoids a pattern if no subsequence has the same relative order as that pattern. The one-line form of $\pi$ is $(\pi(1),\ldots,\pi(n))$. The standard cycle word is $C(\pi)=(1,\pi(1),\ldots,\pi^{n-1}(1))$. Take the $n$ rotations of this word, including the rotation by zero positions. The Padovan sequence is indexed by $P_0=1$, $P_1=P_2=0$, and $P_{m+3}=P_{m+1}+P_m$ for $m\ge 0$.
