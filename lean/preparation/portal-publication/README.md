# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peng’s Question 5.1 on zero-dimensional shadowing extensions

## Original statement

    Does every compact Hausdorff dynamical system $(X,f)$ with the shadowing property admit a compact Hausdorff zero-dimensional dynamical system $(Y,g)$ with the shadowing property and a continuous surjection $\pi:Y\to X$ satisfying $\pi\circ g=f\circ\pi$?

## Source or original work

    Dekui Peng, “Shadowing in Dynamical Systems: Zero-Dimensional Extensions and Inverse Limits,” arXiv:2606.14435v3 (2 August 2026). §5.1, “The non-metrizable extension problem,” Question 5.1, printed and PDF p. 21.

## Definitions and assumptions

    The dynamics are continuous self-maps $f:X\to X$ and $g:Y\to Y$. Zero-dimensional means having a base of clopen sets. Time runs over $n=0,1,\ldots$, with the zeroth iterate equal to the identity.
    
    For a continuous self-map $h:Z\to Z$, shadowing means that for every finite open cover $\mathcal C$ of $Z$ there is a finite open cover $\mathcal D$ of $Z$ with the following property. Whenever $(z_n)_{n\ge 0}$ is a sequence in $Z$ for which $h(z_n)$ and $z_{n+1}$ lie in a common member of $\mathcal D$ for every $n\ge 0$, there is a point $z\in Z$ such that $h^n(z)$ and $z_n$ lie in a common member of $\mathcal C$ for every $n\ge 0$.
