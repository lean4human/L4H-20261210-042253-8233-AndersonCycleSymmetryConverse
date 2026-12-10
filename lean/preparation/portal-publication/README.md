# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lindblad–Guerrero’s symmetry converse for binary Anderson potentials on cycles

## Original statement

    For each integer $L>2$, let $\Delta$ be the graph Laplacian of the cycle on $\mathbb Z/L\mathbb Z$. Let $v\colon\mathbb Z/L\mathbb Z\to\{-1,1\}$, write $V=\operatorname{diag}(v)$, and set $H_t=\Delta+tV$ for $t\in\mathbb R$.
    
    Call $V$ bad if, for every real $t$, the matrix $H_t$ has a repeated eigenvalue or has a nonzero eigenvector with a zero coordinate.
    
    Does every bad $V$ admit a real orthogonal matrix $O$ with $O\ne I$ and $O\ne -I$ such that $O\Delta=\Delta O$ and $OV=VO$?

## Source or original work

    Oluyinka Lindblad and Ezra Guerrero, Simple Eigenvalues and Non-vanishing Eigenvectors of the Anderson Model, arXiv:2512.00278v1 (29 November 2025). §1.1, p. 3, second sentence of the first paragraph after Theorem 1.3. Restated in §4, p. 8, paragraph after the proof of Theorem 1.3, as the converse of Lemma 3.2. This target takes the one-dimensional binary case.
    
    > Conversely, we also ask whether every bad potential shares a nontrivial symmetry with the laplacian.

## Definitions and assumptions

    The two neighbors of $j$ are $j-1$ and $j+1$ modulo $L$, so $(\Delta z)(j)=2z(j)-z(j-1)-z(j+1)$. The question ranges over all binary assignments on all such cycles.
    
    In the Lean target, simplicity means that each complex root of the characteristic polynomial has multiplicity one. Eigenvectors are taken over $\mathbb C$. Since $H_t$ is real symmetric, its eigenvalues are real and any complex eigenvector with a zero coordinate has a nonzero real or imaginary part that is a real eigenvector with the same zero coordinate. The symmetries are real orthogonal matrices. The scalar matrices $I$ and $-I$ count as trivial.
