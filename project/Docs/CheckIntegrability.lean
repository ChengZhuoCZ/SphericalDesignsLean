import SphericalDesigns

/-!
The theorem's type uses only Mathlib objects and also asks for integrability
against exactly the measure appearing on the right hand side. The proof
starts from the normalized finite-set formulation in the default library.
-/
open MeasureTheory
namespace SphericalDesigns.ManuscriptChecks

theorem exact_paper_statement_with_integrability (t : ℤ) (ht : 1 ≤ t) :
    ∃ X : Finset ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1),
      (X.card : ℤ) = (t + 1)^2 ∧
      ∀ p : MvPolynomial (Fin 3) ℝ, (p.totalDegree : ℤ) ≤ t →
        Integrable (fun x : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 =>
          MvPolynomial.eval (fun i => x.val i) p)
          (ENNReal.ofReal (1 / (4 * Real.pi)) •
            (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere) ∧
        (1 / (X.card : ℝ)) * (∑ x ∈ X, MvPolynomial.eval (fun i => x.val i) p) =
          ∫ x : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
            MvPolynomial.eval (fun i => x.val i) p
              ∂(ENNReal.ofReal (1 / (4 * Real.pi)) •
                (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere) := by
  have hm : ENNReal.ofReal (1 / (4 * Real.pi)) •
      (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere =
      SphericalDesigns.normalizedArea := by
    rw [SphericalDesigns.normalizedArea, SphericalDesigns.area_univ,
      one_div, ENNReal.ofReal_inv_of_pos (by positivity)]
    rfl
  obtain ⟨X, hcard, h⟩ := SphericalDesigns.spherical_designs_normalized t ht
  refine ⟨X, hcard, fun p hp => ?_⟩
  have hre : (X.card : ℝ) = ((t : ℝ) + 1)^2 := by exact_mod_cast hcard
  have mem : SphericalDesigns.restrictPoly p ∈ SphericalDesigns.degreeRestrictions t :=
    ⟨p, hp, rfl⟩
  rw [hm, hre]
  exact ⟨(SphericalDesigns.restriction_integrable mem).2.2, h _ mem⟩

set_option pp.funBinderTypes true
#check exact_paper_statement_with_integrability
#print axioms exact_paper_statement_with_integrability

end SphericalDesigns.ManuscriptChecks
