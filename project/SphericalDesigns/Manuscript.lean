import SphericalDesigns.Statement
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-! The surface area, the factor in the printed identity, and two equivalent
ways to index the exact same set of nodes in the overview of the manuscript. -/

open MeasureTheory Set
open scoped BigOperators ENNReal

namespace SphericalDesigns
noncomputable section

/-- Three times the Euclidean unit ball volume, by radial disintegration. -/
theorem surfaceArea_total : (area univ).toReal = 4 * Real.pi := by
  rw [area, Measure.toSphere_apply_univ, EuclideanSpace.volume_ball_fin_three]
  have h : 0 ≤ Real.pi * 4 / 3 := by positivity
  simp [Ambient, ENNReal.toReal_ofReal h]
  ring

theorem area_univ : area univ = ENNReal.ofReal (4 * Real.pi) := by
  rw [← surfaceArea_total, ENNReal.ofReal_toReal (measure_ne_top area univ)]

theorem integral_normalizedArea (f : Sphere2 → ℝ) :
    (∫ y, f y ∂normalizedArea) = 1 / (4 * Real.pi) * ∫ y, f y ∂area := by
  rw [normalizedArea, integral_smul_measure, ENNReal.toReal_inv, surfaceArea_total,
    smul_eq_mul, one_div]

/-- The set formulation of the boxed identity on page 1 of the overview. -/
def PaperDesign (t : ℕ) : Prop :=
  ∃ s : Finset Sphere2, s.card = (t + 1)^2 ∧
    ∀ p : Poly, p.totalDegree ≤ t →
      (1 / (s.card : ℝ)) * (∑ y ∈ s, restrictPoly p y) =
        (1 / (4 * Real.pi)) * ∫ y, restrictPoly p y ∂area

theorem hasSquareDesign_iff_paper (t : ℕ) : HasSquareDesign t ↔ PaperDesign t := by
  classical
  constructor
  · rintro ⟨x, hx, h⟩
    have card : (Finset.univ.image x).card = (t+1)^2 := by
      rw [Finset.card_image_of_injective _ hx, Finset.card_univ, Fintype.card_fin]
    refine ⟨Finset.univ.image x, card, fun p hp => ?_⟩
    rw [card, Finset.sum_image hx.injOn, ← integral_normalizedArea, one_div]
    exact h p hp
  · rintro ⟨s, hc, h⟩
    let e : Fin ((t+1)^2) ≃ ↥s := (Fintype.equivFinOfCardEq
      ((Fintype.card_coe s).trans hc)).symm
    refine ⟨fun i => (e i).val, Subtype.val_injective.comp e.injective, fun p hp => ?_⟩
    have he := e.sum_comp (fun y : ↥s => restrictPoly p y.val)
    change (∑ i, restrictPoly p (e i).val) = ∑ y ∈ s.attach, restrictPoly p y.val at he
    rw [Finset.sum_attach s (restrictPoly p)] at he
    rw [he, integral_normalizedArea, ← hc, ← one_div]
    exact h p hp

/-- The integer quantifier of the overview. On its domain `t.toNat` equals t. -/
theorem manuscriptClaim_iff_paper :
    ManuscriptClaim ↔ ∀ t : ℤ, 1 ≤ t → PaperDesign t.toNat := by
  constructor
  · intro h t ht
    exact (hasSquareDesign_iff_paper _).mp (h _ (by omega))
  · intro h t ht
    apply (hasSquareDesign_iff_paper _).mpr
    simpa using h t (by omega)

end
end SphericalDesigns
