# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chirvasitu–Cusick Conjecture 6.1 on the spectrum and order of binomial rules matrices

## Original statement

    Let $i>j\ge 1$ be integers. Define $R(i,j)$ to be the $2^i\times 2^i$ rules matrix of Eq. (6-3) for the quadratic rotation-symmetric binomial $(0,j)+(0,i)$. Its two basic blocks are
    $$
    H_0=\begin{pmatrix}1&1\\1&-1\end{pmatrix},\qquad
    H_1=\begin{pmatrix}1&1\\-1&1\end{pmatrix}.
    $$
    For $k=0,\ldots,2^{i-1}-1$, take $H_{\lfloor k/2^{j-1}\rfloor\bmod 2}$. Append $2^{i-1}-1$ zero columns after each of its two columns and cyclically shift each resulting row $k$ places to the right. Stack these two-row blocks from top to bottom in increasing order of $k$.
    
    Is it true that for every such pair $(i,j)$ both of the following assertions hold?
    
    1. Every complex eigenvalue $\lambda$ of $R(i,j)$ is $\sqrt{2}$ times a root of unity. Equivalently, for each $\lambda$ there is an integer $m\ge 1$ with $(\lambda/\sqrt{2})^m=1$.
    2. The multiplicative order of $R(i,j)/\sqrt{2}$ is exactly $2\,\operatorname{lcm}(4,i-j,i+j)$. The order is the least positive power giving the identity matrix.

## Source or original work

    Alexandru Chirvasitu and Thomas W. Cusick, “Quadratic rotation symmetric Boolean functions,” arXiv:2304.12734v1, 25 April 2023. Section 6, Conjecture 6.1 and Eq. (6-3), printed p. 19. The matrices H₀ and H₁ are defined on p. 18.

## Definitions and assumptions

    The indices $i,j$ are integers with $i>j\ge 1$. Eigenvalues are taken over $\mathbb C$, and the multiplicative order is taken under ordinary multiplication of real square matrices.
