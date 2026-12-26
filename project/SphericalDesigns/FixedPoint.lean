import FixedPointTheorems.brouwer
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Analysis.Normed.Module.Convex

open Set Metric
namespace SphericalDesigns
noncomputable section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A fixed point of the right-inverse correction is an exact zero. No
approximation, uniqueness, or contraction of the iteration is being assumed. -/
theorem zero_at_fixed_point (J : E →ₗ[ℝ] F) (R : F →ₗ[ℝ] E) (Fmap : E → F)
    (rightInv : ∀ v, J (R v) = v) {u : E} (hu : u = - R (Fmap u - J u)) :
    Fmap u = 0 := by
  have h := congrArg J hu
  rw [map_neg, rightInv, neg_sub] at h
  exact (sub_eq_self.mp h.symm)

/-- The common fixed point argument in Appendices A, B and C. The hypothesis
is a quantitative residual bound on the ball, not an assumption of a zero. -/
theorem exists_zero_on_ball (J : E →L[ℝ] F) (R : F →L[ℝ] E) (Fmap : E → F)
    (rightInv : ∀ v, J (R v) = v) (ρ : ℝ) (hρ : 0 ≤ ρ)
    (hcont : Continuous Fmap)
    (bound : ∀ u, ‖u‖ ≤ ρ → ‖R (Fmap u - J u)‖ ≤ ρ) :
    ∃ u : E, ‖u‖ ≤ ρ ∧ Fmap u = 0 := by
  let B := closedBall (0:E) ρ
  let H : C(B,B) := ⟨fun u => ⟨-R (Fmap u.val - J u.val), by
      simpa only [B, mem_closedBall, dist_zero_right, norm_neg] using
        (bound u.val (by simpa only [B, mem_closedBall, dist_zero_right] using u.property))⟩,
      by fun_prop⟩
  obtain ⟨u, hu⟩ := brouwer_fixed_point B (convex_closedBall _ _)
    (isCompact_closedBall _ _) ⟨0, mem_closedBall_self hρ⟩ H
  refine ⟨u.val, (by simpa only [B, mem_closedBall, dist_zero_right] using u.property), ?_⟩
  apply zero_at_fixed_point J.toLinearMap R.toLinearMap Fmap rightInv
  exact (congrArg Subtype.val hu).symm

/-- The uniform construction cannot solve the latitude and motion fixed-point
problems independently. This theorem uses Brouwer *once on their product*.
The latitude and motion maps may each depend on both variables; the linear
right inverse can vary with the latitude parameter. -/
theorem simultaneous_zero {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]
    [FiniteDimensional ℝ P] (box : Set P) (ball : Set E)
    (hc₁ : Convex ℝ box) (hc₂ : Convex ℝ ball)
    (hk₁ : IsCompact box) (hk₂ : IsCompact ball) (hn₁ : box.Nonempty) (hn₂ : ball.Nonempty)
    (lat : P × E → P) (resid : P × E → F)
    (J : P → E →ₗ[ℝ] F) (R : P → F →ₗ[ℝ] E) (rightInv : ∀ p ∈ box, ∀ v, J p (R p v) = v)
    (newLat : ∀ z ∈ box ×ˢ ball, lat z ∈ box)
    (newMotion : ∀ z ∈ box ×ˢ ball, - R z.1 (resid z - J z.1 z.2) ∈ ball)
    (hcont : ContinuousOn (fun z : P × E => (lat z, -R z.1 (resid z - J z.1 z.2)))
      (box ×ˢ ball)) :
    ∃ p ∈ box, ∃ u ∈ ball, lat (p,u) = p ∧ resid (p,u) = 0 := by
  let D := box ×ˢ ball
  let T : C(D,D) := ⟨fun z => ⟨(lat z.val,-R z.val.1 (resid z.val-J z.val.1 z.val.2)),
    newLat z.val z.property, newMotion z.val z.property⟩,
    (continuousOn_iff_continuous_restrict.mp hcont).subtype_mk _⟩
  obtain ⟨z,hz⟩ := brouwer_fixed_point D (hc₁.prod hc₂) (hk₁.prod hk₂) (hn₁.prod hn₂) T
  have hpair := congrArg Subtype.val hz
  refine ⟨z.val.1,z.property.1,z.val.2,z.property.2,congrArg Prod.fst hpair,?_⟩
  apply zero_at_fixed_point (J z.val.1) (R z.val.1) (fun u => resid (z.val.1,u))
    (rightInv _ z.property.1)
  exact (congrArg Prod.snd hpair).symm

end
end SphericalDesigns
