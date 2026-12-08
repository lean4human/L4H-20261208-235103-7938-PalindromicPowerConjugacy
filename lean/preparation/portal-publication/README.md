# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambrož–Kadlec–Masáková–Pelantová, Section 7(i), on powers conjugate to morphisms with palindromic letter images

## Original statement

    Let $A$ be a finite alphabet and let $\varphi\colon A^*\to A^*$ be a free-monoid morphism. A word is a palindrome if it equals its reversal. Two morphisms $\alpha,\beta\colon A^*\to A^*$ are conjugate if one word $w\in A^*$ satisfies $\alpha(a)w=w\beta(a)$ for all $a\in A$, or satisfies $w\alpha(a)=\beta(a)w$ for all $a\in A$.
    
    Characterize the morphisms $\varphi$ for which there exist a positive integer $k$ and a morphism $\psi\colon A^*\to A^*$ such that $\varphi^k$ is conjugate to $\psi$ and every letter image $\psi(a)$ is a palindrome.
    
    The Lean target asks for an effective characterization. Give a single total computable rule on finite tables of letter images that returns true exactly for morphisms with this property.

## Source or original work

    Petr Ambrož, Ondřej Kadlec, Zuzana Masáková and Edita Pelantová. Palindromic length of words and morphisms in class P. arXiv:1812.00711v2 (4 December 2018). Theoretical Computer Science 780 (2019), 74–83. DOI 10.1016/j.tcs.2019.02.024. §7(i), printed p. 14 of arXiv:1812.00711v2. Conjugacy is defined in §3, Definition 6, p. 5. Fixed PDF https://arxiv.org/pdf/1812.00711v2#page=14.

## Definitions and assumptions

    Use the full finite alphabet of the morphism. The empty word is permitted as a letter image and as a conjugating word. The power is repeated composition. For the computable rule, number the letters $0,\ldots,|A|-1$ and give their images in that order. Its required equivalence applies to all valid tables.
