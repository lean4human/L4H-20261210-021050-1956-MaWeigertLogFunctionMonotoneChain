# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ma–Weigert Conjecture 4.6 on nesting of derivative-sign regions for log-functions

## Original statement

    Prove that for every positive integer $n$ the regions satisfy
    $$
    D_{n,k+1}\subseteq D_{n,k}\qquad (k\ge 1),
    $$
    and that their intersection over positive orders is
    $$
    \bigcap_{k=1}^{\infty}D_{n,k}
    =\bigl\{p\in\mathbb{R}[y]:\deg p\le n\text{ and }f_p\text{ is completely monotone on }(0,\infty)\bigr\}.
    $$

## Source or original work

    Rourou Ma and Julian Weigert, Complete monotonicity of log-functions, arXiv:2505.04225v2 (13 October 2025). §4, Conjecture 4.6, printed and PDF p. 16.

## Definitions and assumptions

    For a real polynomial $p$, let $f_p(x)=p(\log x)/x$ for $x>0$. For a positive integer $n$ and a nonnegative integer $k$, define
    $$
    D_{n,k}=\bigl\{p\in\mathbb{R}[y]:\deg p\le n\text{ and }(-1)^k f_p^{(k)}(x)\ge 0\text{ for every }x>0\bigr\}.
    $$
    The degree bound includes the zero polynomial. The function $f_p$ is smooth on $(0,\infty)$, and complete monotonicity there means that the same inequality holds for every nonnegative integer $k$, with $f_p^{(0)}=f_p$. The positive domain follows Definition 1.1 and Example 4.5.
