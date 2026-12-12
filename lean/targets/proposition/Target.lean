import Mathlib

open Set
open scoped BigOperators

/-- Use the vertex labels to orient each undirected edge once. -/
abbrev PinedaMetricQ92.Edge {n : ℕ} (G : SimpleGraph (Fin n)) :=
  {e : Fin n × Fin n // e.1 < e.2 ∧ G.Adj e.1 e.2}

/-- A chain of edge segments, with length measured by their interval coordinates. -/
inductive PinedaMetricQ92.EdgeChain {E X : Type} (length : E → ℝ)
    (chart : (e : E) → Icc 0 (length e) → X) : X → X → ℝ → Prop
  | nil (p : X) : PinedaMetricQ92.EdgeChain length chart p p 0
  | cons (e : E) (s t : Icc 0 (length e)) {q : X} {tailLength : ℝ} :
      PinedaMetricQ92.EdgeChain length chart (chart e t) q tailLength →
      PinedaMetricQ92.EdgeChain length chart (chart e s) q (|s.val - t.val| + tailLength)

open PinedaMetricQ92

/-- The finite interval realization with its intrinsic shortest path metric. -/
structure PinedaMetricQ92.Realization {n : ℕ} (G : SimpleGraph (Fin n))
    (X : Type) [MetricSpace X] where
  length : Edge G → ℝ
  length_pos : ∀ e, 0 < length e
  vertex : Fin n → X
  vertex_injective : Function.Injective vertex
  chart : (e : Edge G) → Icc 0 (length e) → X
  chart_isometry : ∀ e, Isometry (chart e)
  chart_start : ∀ e, chart e ⟨0, le_rfl, (length_pos e).le⟩ = vertex e.val.1
  chart_finish : ∀ e, chart e ⟨length e, (length_pos e).le, le_rfl⟩ = vertex e.val.2
  interior_avoids_vertices : ∀ e (t : Icc 0 (length e)),
    0 < t.val → t.val < length e → ∀ v, chart e t ≠ vertex v
  interiors_disjoint : ∀ e e' (s : Icc 0 (length e)) (t : Icc 0 (length e')),
    e ≠ e' → 0 < s.val → s.val < length e →
    0 < t.val → t.val < length e' → chart e s ≠ chart e' t
  cover : ∀ x, (∃ v, vertex v = x) ∨ ∃ e t, chart e t = x
  shortest_chain : ∀ p q, EdgeChain length chart p q (dist p q)

/-- An extension used to write derivatives within the closed edge interval. -/
noncomputable def PinedaMetricQ92.Realization.edgeValues {n : ℕ} {G : SimpleGraph (Fin n)}
    {X : Type} [MetricSpace X] (Γ : Realization G X) (u : X → ℝ)
    (e : Edge G) (t : ℝ) : ℝ := by
  classical
  exact if ht : t ∈ Icc 0 (Γ.length e) then u (Γ.chart e ⟨t, ht⟩) else 0

/-- A nonzero real eigenfunction with the edge equation and Kirchhoff vertex conditions. -/
def PinedaMetricQ92.Realization.IsEigenfunction {n : ℕ} {G : SimpleGraph (Fin n)}
    {X : Type} [MetricSpace X] (Γ : Realization G X) (eigenvalue : ℝ) (u : X → ℝ) : Prop := by
  classical
  letI : Fintype (Edge G) := Fintype.ofFinite (Edge G)
  exact u ≠ 0 ∧ Continuous u ∧ ∃ slope : Edge G → ℝ → ℝ,
    (∀ e (t : Icc 0 (Γ.length e)),
      HasDerivWithinAt (Γ.edgeValues u e) (slope e t.val) (Icc 0 (Γ.length e)) t.val ∧
      HasDerivWithinAt (slope e) (-(eigenvalue * u (Γ.chart e t))) (Icc 0 (Γ.length e)) t.val) ∧
    ∀ v : Fin n,
      (∑ e : Edge G, ((if e.val.1 = v then slope e 0 else 0) -
        (if e.val.2 = v then slope e (Γ.length e) else 0))) = 0

/-- The positive Kirchhoff eigenvalues on the finite metric tree. -/
def PinedaMetricQ92.Realization.positiveSpectrum {n : ℕ} {G : SimpleGraph (Fin n)}
    {X : Type} [MetricSpace X] (Γ : Realization G X) : Set ℝ :=
  {eigenvalue | 0 < eigenvalue ∧ ∃ u : X → ℝ, Γ.IsEigenfunction eigenvalue u}

/-- Pineda Montoya et al., arXiv:2612.02764v1, Question 9.2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.IsTree →
    ∀ (X : Type) [MetricSpace X] (Γ : Realization G X),
      (∃ (D : ℝ) (γ : Icc 0 D → X),
        0 < D ∧ Isometry γ ∧ (∀ p q : X, dist p q ≤ D) ∧
          ∀ v : Fin n, 3 ≤ (G.neighborSet v).ncard → Γ.vertex v ∈ range γ) →
      (∃ eigenvalue, IsLeast Γ.positiveSpectrum eigenvalue) ∧
        ∀ eigenvalue, IsLeast Γ.positiveSpectrum eigenvalue →
          ∀ u : X → ℝ, Γ.IsEigenfunction eigenvalue u →
            ∀ p q : X, (∀ r : X, u r ≤ u p) → (∀ r : X, u q ≤ u r) →
              dist p q = Metric.diam (univ : Set X)
