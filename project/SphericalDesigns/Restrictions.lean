import SphericalDesigns.Printed
import SphericalDesigns.Moments

/-! The space of functions in the boxed identity of the overview. -/
open MeasureTheory
namespace SphericalDesigns

/-- The restrictions to the sphere of all real polynomials of total degree at most t. -/
def degreeRestrictions (t : ℤ) : Set (Sphere2 → ℝ) :=
  {f | ∃ p : MvPolynomial (Fin 3) ℝ, (p.totalDegree : ℤ) ≤ t ∧ f = restrictPoly p}

theorem restriction_integrable {t : ℤ} {f : Sphere2 → ℝ} (hf : f ∈ degreeRestrictions t) :
    Continuous f ∧ Integrable f area ∧ Integrable f normalizedArea := by
  obtain ⟨p, _, rfl⟩ := hf
  have h : Continuous (restrictPoly p) := (polyCM p).continuous
  exact ⟨h, integrableOn_univ.mp (h.continuousOn.integrableOn_compact isCompact_univ),
    continuous_integrable (polyCM p)⟩

/-- Passing from polynomials to their restrictions preserves both the point
count and the quantifier order. This version uses the probability measure. -/
theorem hasSquareDesign_iff_restrictions (t : ℤ) (ht : 1 ≤ t) :
    HasSquareDesign t.toNat ↔
      ∃ s : Finset Sphere2, (s.card : ℤ) = (t + 1)^2 ∧
        ∀ f ∈ degreeRestrictions t,
          (1 / ((t : ℝ) + 1)^2) * (∑ y ∈ s, f y) = ∫ y, f y ∂normalizedArea := by
  have e : (((t.toNat + 1)^2 : ℕ) : ℤ) = (t+1)^2 := by
    simpa only [Fintype.card_fin] using points_as_integer t ht
  rw [hasSquareDesign_iff_paper]
  constructor
  · rintro ⟨s, sc, h⟩
    refine ⟨s, sc ▸ e, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    rw [integral_normalizedArea, ← points_as_real t ht, ← sc]
    exact h p (by omega)
  · rintro ⟨s, sc, h⟩
    have hc : s.card = (t.toNat+1)^2 := by exact_mod_cast (sc.trans e.symm)
    refine ⟨s, hc, fun p hp => ?_⟩
    rw [hc, points_as_real t ht, ← integral_normalizedArea]
    exact h (restrictPoly p) ⟨p, by omega, rfl⟩

end SphericalDesigns
