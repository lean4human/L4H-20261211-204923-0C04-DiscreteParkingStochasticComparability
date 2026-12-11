# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    First-order stochastic comparability in discrete parking

## Original statement

    For a finite simple graph $G$, let $N_G^{\mathrm{seq}}$ and $N_G^{\mathrm{stat}}$ be the terminal occupied-vertex counts in the sequential and static models. Write $F_G^{\mathrm{seq}}(k)=\Pr(N_G^{\mathrm{seq}}\le k)$ and $F_G^{\mathrm{stat}}(k)=\Pr(N_G^{\mathrm{stat}}\le k)$ for their cumulative distribution functions.
    
    Are the two counts comparable in first-order stochastic order on every finite simple graph $G$? For each graph, does at least one of the following two inequalities hold at every nonnegative integer cutoff?
    
    $$
    \bigl(\forall k\in\mathbb{Z}_{\ge 0}\quad F_G^{\mathrm{seq}}(k)\le F_G^{\mathrm{stat}}(k)\bigr)
    \quad\lor\quad
    \bigl(\forall k\in\mathbb{Z}_{\ge 0}\quad F_G^{\mathrm{stat}}(k)\le F_G^{\mathrm{seq}}(k)\bigr).
    $$

## Source or original work

    Robinson Higuita-Diaz, Lykos López, and Alejandro Roldán-Correa. Random Sequential Adsorption versus the Uniform Ensemble of Jammed Configurations: Stochastic Dominance on Graphs. 2026, version two. Section Two, subsection two, second guiding question, page four.

## Definitions and assumptions

    In the sequential model, start with all vertices available. At each step choose one of the available vertices uniformly at random, occupy it, and remove it and all its neighbors from the available set. Stop when the available set is empty. In the static model, choose uniformly among all inclusion-maximal independent sets of $G$ and take the size of the chosen set. The stochastic order is weak, so identical distributions satisfy both directions.
