# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hiai’s Problem 3.20 on the log-majorization of the spectral geometric mean by the Log-Euclidean mean

## Original statement

    Let $A,B$ be positive definite complex $n\times n$ matrices. With real powers and logarithms defined by spectral functional calculus, put
    
    $$
    A\#_\beta B=A^{1/2}(A^{-1/2}BA^{-1/2})^\beta A^{1/2},\qquad \#=\#_{1/2},
    $$
    $$
    F_\alpha(A,B)=(A^{-1}\#B)^\alpha A(A^{-1}\#B)^\alpha,\qquad
    SG_{\alpha,p}(A,B)=F_\alpha(A^p,B^p)^{1/p},
    $$
    $$
    LE_\alpha(A,B)=\exp\!\bigl((1-\alpha)\log A+\alpha\log B\bigr).
    $$
    
    For positive definite $X,Y$, write $X\prec_{\log}Y$ when their eigenvalues, listed in decreasing order with multiplicities, satisfy
    
    $$
    \prod_{i=1}^k\lambda_i(X)\le \prod_{i=1}^k\lambda_i(Y)
    \quad (1\le k\le n),\qquad \det X=\det Y.
    $$
    
    Does every positive integer $n$, every $\alpha>1$ and $p>0$, and every such pair $A,B$ satisfy
    
    $$
    SG_{\alpha,p}(A,B)\prec_{\log} LE_\alpha(A,B)\,?
    $$

## Source or original work

    Fumio Hiai, Log-majorizations between quasi-geometric type means for matrices, Linear Algebra and its Applications 735 (2026), 123–174. arXiv:2510.04691v3 (20 January 2026). DOI 10.1016/j.laa.2026.01.003. §3.4, Problem 3.20, p. 22, and the summary table on p. 23. Definitions are in §2, pp. 4–5 and 7. Proposition 2.1(2), pp. 5–6, gives the reduction to positive definite inputs.

## Definitions and assumptions

    The Lean target uses positive definite inputs, for which the inverse is the ordinary matrix inverse. The paper also defines the means on positive semidefinite pairs with $s(A)\ge s(B)$, where $s$ is the support projection. By Proposition 2.1(2), both means on that domain are limits along $(A+\varepsilon I,B+\varepsilon I)$ as $\varepsilon\downarrow0$. Continuity of the ordered eigenvalues and determinant makes the two universal assertions equivalent.
