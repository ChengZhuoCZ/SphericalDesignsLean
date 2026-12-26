import SphericalDesigns.Orbits.Through125
import SphericalDesigns.Dense.Conclusion
import SphericalDesigns.Dense.allFinite
import SphericalDesigns.UniformConclusion
import SphericalDesigns.Restrictions

/-!
# Equal-weight spherical designs with exactly (t + 1)² points

The three ranges are disjoint. The integer in the finite tables is L = t + 1.
In particular degree 999 belongs to the uniform range.
-/
open MeasureTheory
namespace SphericalDesigns

theorem squareDesign_middle (t : ℕ) (lo : 126 ≤ t) (hi : t ≤ 998) : HasSquareDesign t :=
  Dense.allFinite.design (by omega) (by omega)

/-- The original project's target, quantified over positive natural numbers. -/
theorem manuscriptClaim : ManuscriptClaim := by
  intro t ht
  by_cases a : t ≤ 125
  · exact squareDesign_through_125 t ht a
  by_cases b : t ≤ 998
  · exact squareDesign_middle t (by omega) b
  exact squareDesign_from_999 t (by omega)

/-- The integer-quantified finite-set formulation from the overview. -/
theorem paperDesign (t : ℤ) (ht : 1 ≤ t) : PaperDesign t.toNat :=
  manuscriptClaim_iff_paper.mp manuscriptClaim t ht

/-- One injectively indexed family, exact for every real polynomial of
total degree at most t. The measure on the right is ordinary surface area. -/
theorem equal_weight_spherical_designs (t : ℤ) (ht : 1 ≤ t) :
    ∃ x : Fin ((t.toNat + 1)^2) → Sphere2, Function.Injective x ∧
      ∀ p : MvPolynomial (Fin 3) ℝ, (p.totalDegree : ℤ) ≤ t →
        (1 / ((t : ℝ) + 1)^2) *
            ∑ j, MvPolynomial.eval (fun k => (x j).val k) p =
          (1 / (4 * Real.pi)) *
            ∫ y : Sphere2, MvPolynomial.eval (fun k => y.val k) p ∂area := by
  obtain ⟨x, inj, h⟩ := manuscriptClaim t.toNat (by omega)
  exact ⟨x, inj, h.printed ht⟩

/-- The same identity for functions in the restriction space, with the
cardinality stated in ℤ and the integral taken against normalized area. -/
theorem spherical_designs_normalized (t : ℤ) (ht : 1 ≤ t) :
    ∃ s : Finset Sphere2, (s.card : ℤ) = (t + 1)^2 ∧
      ∀ f ∈ degreeRestrictions t,
        (1 / ((t : ℝ) + 1)^2) * (∑ y ∈ s, f y) = ∫ y, f y ∂normalizedArea :=
  (hasSquareDesign_iff_restrictions t ht).mp (manuscriptClaim t.toNat (by omega))

end SphericalDesigns
