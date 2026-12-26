import SphericalDesigns.FixedPoint
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic

open scoped InnerProductSpace
namespace SphericalDesigns
noncomputable section
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]

/-- From an actual adjoint pairing plus a positive row singular-value bound
we construct the linear right inverse and bound its norm. No right inverse
or approximate solution is a hypothesis. The constructed operator is
K(JK)⁻¹, with K the (real) adjoint of J. -/
theorem exists_bounded_right_inverse (J : E →L[ℝ] F) (K : F →L[ℝ] E)
    (adj : ∀ x y, ⟪K y,x⟫_ℝ = ⟪y,J x⟫_ℝ)
    (s : ℝ) (hs : 0 < s) (lower : ∀ y, s*‖y‖ ≤ ‖K y‖) :
    ∃ R : F →L[ℝ] E, (∀ z, J (R z) = z) ∧ ‖R‖ ≤ s⁻¹ := by
  let G := J.toLinearMap.comp K.toLinearMap
  have identity (y : F) : ‖K y‖^2 = ⟪y,G y⟫_ℝ :=
    (real_inner_self_eq_norm_sq (K y)).symm.trans (adj (K y) y)
  have hG0 (y : F) (h : G y = 0) : y = 0 := by
    have hy := identity y
    rw [h,inner_zero_right] at hy
    have hk : ‖K y‖ = 0 := by nlinarith only [hy, norm_nonneg (K y)]
    have bound := lower y
    rw [hk] at bound
    exact norm_eq_zero.mp <| le_antisymm (nonpos_of_mul_nonpos_right bound hs) (norm_nonneg _)
  have hG : Function.Injective G := by
    intro a b h
    apply sub_eq_zero.mp
    exact hG0 _ (by rw [map_sub,h,sub_self])
  let U := LinearEquiv.ofBijective G ⟨hG,LinearMap.injective_iff_surjective.mp hG⟩
  let R := K.comp U.symm.toLinearMap.toContinuousLinearMap
  have hg (z : F) : G (U.symm z) = z := U.apply_symm_apply z
  refine ⟨R, hg, R.opNorm_le_bound (by positivity) ?_⟩
  intro z
  change ‖K (U.symm z)‖ ≤ s⁻¹ * ‖z‖
  let y := U.symm z
  have he : ‖K y‖^2 ≤ ‖y‖*‖z‖ := by
    rw [identity, hg]
    exact real_inner_le_norm _ _
  by_cases hk : ‖K y‖=0
  · change ‖K y‖ ≤ _
    rw [hk]; positivity
  · have hkpos := lt_of_le_of_ne (norm_nonneg (K y)) (Ne.symm hk)
    have h₁ := mul_le_mul_of_nonneg_right (lower y) (norm_nonneg z)
    have h₂ := mul_le_mul_of_nonneg_left he hs.le
    have h₃ : (s*‖K y‖) * ‖K y‖ ≤ ‖z‖ * ‖K y‖ := by nlinarith only [h₁,h₂]
    have bound := (mul_le_mul_iff_left₀ hkpos).mp h₃
    change ‖K y‖ ≤ _
    rwa [← div_eq_inv_mul, le_div_iff₀ hs, mul_comm]

end
end SphericalDesigns
