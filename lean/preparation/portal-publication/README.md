# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lavi’s sharp entrywise power-sum bound above exponent two

## Original statement

    For every pair of integers $1\le r\le n$ and every real $p>2$, prove the exact maximum
    
    $$
    \max_{\substack{A\in\mathbb R^{n\times n}\ \mathrm{doubly\ stochastic}\\ \operatorname{rank}_{\mathbb R} A\le r}}\ \sum_{i,j=1}^{n} a_{ij}^{p}=r-1+(n-r+1)^{2-p}.
    $$
    
    Prove that the maximum is attained by $I_{r-1}\oplus J_{n-r+1}$, where $J_s$ is the $s\times s$ matrix with all entries equal to $1/s$. For $r=1$ the attaining matrix is $J_n$.

## Source or original work

    Yair Lavi, Vector Packing and Sharp Bounds for Matrices of Bounded Rank, arXiv:2612.02539v1 (2026), DOI 10.48550/arXiv.2612.02539, §6.4, “Limits of balanced-block extremality,” closing paragraph, p. 23. The two closing sentences read
    
    > Optimizing general convex entrywise functions and treating all exponents above two calls for an additional reduction. Those questions, together with general divergences, are reserved for a separate treatment.

## Definitions and assumptions

    A real matrix $A=(a_{ij})$ is doubly stochastic if all its entries are nonnegative and each row sum and each column sum equals one. Rank is ordinary real matrix rank. The powers are real powers with $0^p=0$ for $p>2$.
    
    The Lean witness labels the indices by a map $c$ from $n$ indices to $r$ labels. Entries with the same label equal the reciprocal of that fiber’s size, and entries with different labels equal zero. One fiber has size $n-r+1$ and each other fiber has size one, giving the stated direct sum after simultaneously ordering rows and columns by their labels.
