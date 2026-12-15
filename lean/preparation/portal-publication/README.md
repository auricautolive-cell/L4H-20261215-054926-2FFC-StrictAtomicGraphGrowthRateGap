# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strict gap between atomic and graph growth rates

## Original statement

    For every integer $d\ge2$, the strict comparison $u_d<\log b_d$ holds.

## Source or original work

    Dubin and Peled, arXiv 2612.01128v1, Appendix A.2, pages 21 and 22.

## Definitions and assumptions

    Fix an integer $d\ge2$. For $0<a,\beta<1/2$ and $x>0$ put $h(u)=(d-1)\frac{u}{1-u}\log u-2\log(1-u)$, $\eta=\max\{h(\beta),h(2\beta)\}$, $H(u)=-u\log u-(1-u)\log(1-u)$, $\Psi(u)=-(d-1)H(u)-\log((d+1)!)+u(1+x+\eta)+(1-u)((d+1)\log(d+1)-d+\log(e^x-1-x)-(d+1)\log x)$, $U=\max\{\Psi(a),\Psi(2a)\}$. Set $u_d=U$ at $(\beta,a,x)=(1/25,1/12,7/4)$ for $d=2$ and $(1/7,1/6,5/2)$ for $d=3$. For $d\ge4$ take $\beta=(d-2)/(2d)$ and $u_d=1-\log((d+1)!)+\eta$. Use $\pi_j(t)=1-e^{-t}\sum_{i<j}t^i/i!$, $t>0$, $t\pi_d(t)/\pi_{d+1}(t)=2d$, $b_d=(2d/e)^d e^t\pi_{d+1}(t)/t^{2d}$.
