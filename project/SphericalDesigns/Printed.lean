import SphericalDesigns.Manuscript

/-! The displayed equation with the degree bound in ℤ and the denominator
in ℝ. The same finite family is used for every polynomial. -/

open MeasureTheory
namespace SphericalDesigns

lemma points_as_integer (t : ℤ) (ht : 1 ≤ t) :
    (Fintype.card (Fin ((t.toNat + 1)^2)) : ℤ) = (t + 1)^2 := by
  rw [Fintype.card_fin]
  push_cast
  rw [Int.toNat_of_nonneg (by omega)]

lemma points_as_real (t : ℤ) (ht : 1 ≤ t) :
    (((t.toNat + 1)^2 : ℕ) : ℝ) = ((t : ℝ) + 1)^2 := by
  have h := points_as_integer t ht
  rw [Fintype.card_fin] at h
  exact_mod_cast h

theorem ExactTo.printed {t : ℤ} (ht : 1 ≤ t)
    {x : Fin ((t.toNat + 1)^2) → Sphere2} (hx : ExactTo t.toNat x)
    (p : MvPolynomial (Fin 3) ℝ) (hp : (p.totalDegree : ℤ) ≤ t) :
    (1 / ((t : ℝ) + 1)^2) *
        ∑ j, MvPolynomial.eval (fun k => (x j).val k) p =
      (1 / (4 * Real.pi)) *
        ∫ y : Sphere2, MvPolynomial.eval (fun k => y.val k) p ∂area := by
  have h := hx p (by omega)
  rw [points_as_real t ht,integral_normalizedArea,←one_div] at h
  exact h

end SphericalDesigns

