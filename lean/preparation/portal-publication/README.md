# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diametral Kirchhoff eigenfunction extrema on compact metric trees (Pineda Montoya et al., Question 9.2)

## Original statement

    Let $\Gamma$ be a compact metric tree with a positive-length diametral path containing every vertex of degree at least three. Thus an isometry $\gamma:[0,D]\to\Gamma$ satisfies
    
    $$
    D=\operatorname{diam}(\Gamma)>0,\qquad
    \{v:\deg_\Gamma(v)\ge 3\}\subseteq\gamma([0,D]).
    $$
    
    Let $\Sigma_K^+(\Gamma)$ be the set of positive Kirchhoff eigenvalues with a nonzero real eigenfunction. The existence clause in the Lean target spells out that this set has a least element
    
    $$
    \lambda_1=\min \Sigma_K^+(\Gamma).
    $$
    
    Does every nonzero real Kirchhoff eigenfunction $u$ for $\lambda_1$ satisfy the following for every $p,q\in\Gamma$?
    
    $$
    \bigl(\forall r\in\Gamma,\ u(q)\le u(r)\le u(p)\bigr)
    \quad\Longrightarrow\quad d_\Gamma(p,q)=\operatorname{diam}(\Gamma).
    $$

## Source or original work

    Santiago Pineda Montoya, Edisson Gallego González, Jaiberth Porras Barrera, Johan Heriberto Rúa Muñoz, When the branches fit inside the diameter: extremal entries of Fiedler vectors on trees, arXiv:2612.02764v1 (1 December 2026), DOI 10.48550/arXiv.2612.02764. §9, p. 17, Question 9.2, “Metric trees.” See §1.1, p. 2, for the interval-edge setting.

## Definitions and assumptions

    In the finite compact metric-graph setting of the question, $\Gamma$ is obtained by gluing the closed edge intervals of a finite tree with at least one edge and with positive real edge lengths. Distances are shortest path lengths on the entire realization.
    
    A real Kirchhoff eigenfunction is continuous on $\Gamma$. Its restriction $u_e$ to each edge solves the edge equation, and the outward derivatives sum to zero at every vertex, including the zero derivative at a leaf.
    
    $$
    -u_e''(t)=\lambda u_e(t),\qquad
    \sum_{e\ni v}\partial_{\mathrm{out},e}u(v)=0.
    $$
    
    Derivatives at interval endpoints are one-sided. Global extrema range over all points of $\Gamma$, including edge interiors. The assertion includes every pair of tied opposite extrema.
