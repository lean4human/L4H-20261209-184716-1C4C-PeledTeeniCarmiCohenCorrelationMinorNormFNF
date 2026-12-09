# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peled–Te’eni–Carmi–Cohen correlation minor operator-norm conjecture without filter normal form

## Original statement

    Let $d_A,d_B\ge 2$ be integers, $d=\min\{d_A,d_B\}$, and $D=\max\{d_A,d_B\}$. Let $h$ be an integer with $\sqrt{Dd}\le h\le d^2$. For a separable density matrix $\rho$ on $\mathbb{C}^{d_A}\otimes\mathbb{C}^{d_B}$, choose any Hilbert–Schmidt orthonormal bases $(A_i)_{i=1}^{d_A^2}$ and $(B_j)_{j=1}^{d_B^2}$ of the real spaces of local Hermitian matrices. Form the real correlation matrix $C$ with $C_{ij}=\operatorname{tr}(\rho(A_i\otimes B_j))$.
    
    The order-$h$ compound matrix $\mathcal{C}_h(C)$ has entries $\det C_{R,S}$ for all $h$-element row sets $R$ and column sets $S$, with each set enumerated in increasing order. Define $\mathcal{M}_{h,\infty}(\rho)=\|\mathcal{C}_h(C)\|_{2\to 2}$, the largest singular value of the compound matrix. Does the following inequality hold for every such $\rho$ and every choice of local bases?
    
    $$\mathcal{M}_{h,\infty}(\rho)\le
    \frac{1}{\sqrt{Dd}}\left[
    \frac{D-1}{D(h-1)}\frac{d-1}{d(h-1)}
    \right]^{(h-1)/2}.$$

## Source or original work

    Bar Y. Peled, Amit Te’eni, Avishy Carmi and Eliahu Cohen, Correlation Minor Norms, Entanglement Detection and Discord, arXiv:2005.12079v2 (2020). Scientific Reports 11 (2021), article 2849. DOI 10.1038/s41598-021-82303-3. §IV, printed p. 4, Eq. (12) and the conjecture immediately after Theorem 3 beginning “As in Theorem 1, we conjecture”.

## Definitions and assumptions

    Separability means that $\rho=\sum_{k=1}^{N}w_k\,\sigma_k\otimes\tau_k$ for some finite family of positive semidefinite trace-one local matrices, with $w_k\ge0$ and $\sum_k w_k=1$. The basis normalization is $\operatorname{tr}(A_i A_{i'})=\delta_{ii'}$ and $\operatorname{tr}(B_j B_{j'})=\delta_{jj'}$. The local reduced states may be arbitrary.
