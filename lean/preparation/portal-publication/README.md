# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Highest and lowest broadcasting channels for a POVM (Mitra, §III.A)

## Original statement

    For a finite-outcome observable $A$ on a finite-dimensional Hilbert space, let $\mathscr{B}(A)$ be the nonempty set of all channels that broadcast $A$. For $\Lambda_1,\Lambda_2\in\mathscr{B}(A)$, write $\Lambda_1\preceq_A\Lambda_2$ if $\Lambda_1=\Lambda_2\circ\Theta$ for some channel $\Theta$ that is nondisturbing for $A$.
    
    Mitra asks whether $\mathscr{B}(A)$ always has a highest element and whether it always has a lowest element. The joint Lean target asks whether every such $A$ has at least one of the two extrema. In symbols, does every such $A$ satisfy
    $$
    (\exists G\in\mathscr{B}(A),\ \forall\Lambda\in\mathscr{B}(A),\ \Lambda\preceq_A G)
    \ \lor\
    (\exists L\in\mathscr{B}(A),\ \forall\Lambda\in\mathscr{B}(A),\ L\preceq_A\Lambda)?
    $$
    The nondisturbing channel may depend on $\Lambda$. A single observable with a nonempty broadcasting-channel set and neither extremum refutes this target and answers both questions in the negative.

## Source or original work

    Arindam Mitra, Layers of classicality in the compatibility of measurements, Phys. Rev. A 104, 022206 (2021), DOI 10.1103/PhysRevA.104.022206, arXiv:2101.05752v4. arXiv:2101.05752v4, §III.A, p. 5, right column, the paragraph after Proposition 4. Restated in §IV, p. 9, right column, the item beginning “Firstly”.

## Definitions and assumptions

    Let $H$ be a finite-dimensional complex Hilbert space. The observable $A=\{A_x\}_{x\in X}$ is a POVM with finitely many outcomes. Each $A_x$ is positive semidefinite and $\sum_{x\in X}A_x=I_H$. A state $\rho$ is positive semidefinite with trace one. A channel is a completely positive trace-preserving linear map. Equivalently, in finite dimensions its action is $\Phi(T)=\sum_j K_j T K_j^\dagger$ with $\sum_j K_j^\dagger K_j=I_H$.
    
    A channel $\Lambda$ from $H$ to $H\otimes H$ broadcasts $A$ if for every state $\rho$ and outcome $x$,
    $$
    \operatorname{Tr}[\Lambda(\rho)(A_x\otimes I_H)]
    =\operatorname{Tr}(\rho A_x)
    =\operatorname{Tr}[\Lambda(\rho)(I_H\otimes A_x)]
    $$
    A channel $\Theta$ from $H$ to itself is nondisturbing for $A$ if $\operatorname{Tr}(\Theta(\rho)A_x)=\operatorname{Tr}(\rho A_x)$ for every state $\rho$ and outcome $x$.
