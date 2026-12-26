import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith

namespace SphericalDesigns

/-- One separation argument for all three finite appendices and the uniform tail:
initial strict separation by twice the allowed displacement preserves distinctness. -/
theorem injective_of_separated_motion {X I : Type*} [PseudoMetricSpace X]
    (initial moved : I → X) (r : ℝ)
    (sep : ∀ i j, i ≠ j → 2 * r < dist (initial i) (initial j))
    (motion : ∀ i, dist (initial i) (moved i) ≤ r) : Function.Injective moved := by
  intro i j h
  by_contra hij
  have h1 := dist_triangle (initial i) (moved i) (initial j)
  have h2 := motion i
  have h3 := motion j
  rw [h, dist_comm (moved j) (initial j)] at h1
  rw [h] at h2
  linarith [sep i j hij]

end SphericalDesigns
