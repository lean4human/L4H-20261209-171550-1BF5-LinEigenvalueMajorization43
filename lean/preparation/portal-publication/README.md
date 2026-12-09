# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s Conjecture 4.3 on eigenvalue majorization for positive semidefinite matrices

## Original statement

    For every integer $n\ge1$, every pair of complex $n\times n$ positive semidefinite matrices $A,B$, and every real $p>0$, the eigenvalue lists satisfy
    $$
    \lambda\!\left(A^2+|BA|^p\right)\succ\lambda\!\left(A^2+|AB|^p\right).
    $$

## Source or original work

    Minghua Lin, On a determinantal inequality arising from diffusion tensor imaging, arXiv:1604.04141v1 (8 April 2016). Communications in Contemporary Mathematics 19 (2017), 1650044. DOI 10.1142/S0219199716500449. §4, Conjecture 4.3, p. 6 of arXiv:1604.04141v1. Matrix absolute value is defined in §1, p. 1, and majorization and eigenvalue ordering in §2, p. 2.

## Definitions and assumptions

    For a complex matrix $X$, let $|X|=(X^*X)^{1/2}$, the positive semidefinite square root. Real powers of $|X|$ are spectral powers. For a Hermitian matrix $M$, the list $\lambda(M)$ gives its eigenvalues in nonincreasing order, with multiplicity.
    
    For two nonincreasing lists $x,y\in\mathbb{R}^n$, the relation $x\succ y$ means
    $$
    \sum_{i=1}^k x_i\ge\sum_{i=1}^k y_i\quad(1\le k\le n),
    \qquad
    \sum_{i=1}^n x_i=\sum_{i=1}^n y_i.
    $$
    The Lean target also includes the empty-matrix case $n=0$, in which both lists are empty and majorization holds.
