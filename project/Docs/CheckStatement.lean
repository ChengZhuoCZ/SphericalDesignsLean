import SphericalDesigns.MainTheorem

/-!
Print the domains of the existential quantifiers. The last type uses only
Mathlib objects. Its integral uses the explicitly scaled surface measure.
See AuditMain.lean for the recursive axiom queries.
-/
open MeasureTheory
open SphericalDesigns
set_option pp.funBinderTypes true

#print Ambient
#print Sphere2
#print area
#print normalizedArea
#print HasSquareDesign
#print ExactTo
#print restrictPoly
#print degreeRestrictions
#check points_as_integer
#check surfaceArea_total
#check equal_weight_spherical_designs
#check spherical_designs_normalized

example (t : ℤ) (ht : 1 ≤ t) :
    ∃ s : Finset ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1),
      (s.card : ℤ) = (t+1)^2 ∧
      ∀ p : MvPolynomial (Fin 3) ℝ, (p.totalDegree : ℤ) ≤ t →
        (1 / (s.card : ℝ)) * (∑ x ∈ s, MvPolynomial.eval (fun i => x.val i) p) =
          ∫ x : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
            MvPolynomial.eval (fun i => x.val i) p
              ∂(ENNReal.ofReal (1 / (4 * Real.pi)) •
                 (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere) := by
  obtain ⟨s, hc, result⟩ := paperDesign t ht
  refine ⟨s, ?_, fun p hp => ?_⟩
  · rw [hc]
    simpa only [Fintype.card_fin] using points_as_integer t ht
  · rw [integral_smul_measure, ENNReal.toReal_ofReal (by positivity), smul_eq_mul]
    exact result p (by omega)
