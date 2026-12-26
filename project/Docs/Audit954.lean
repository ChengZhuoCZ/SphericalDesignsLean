import SphericalDesigns.Box954.LowCriterion
import SphericalDesigns.Box954.ZonalExistence
import SphericalDesigns.Box954.OrderFrameSlices
import SphericalDesigns.Dense.Charts.C954
import SphericalDesigns.Dense.Conclusion
import SphericalDesigns.Restrictions
open SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
#check exists_distinct_zonal
#print axioms exists_distinct_zonal
#print axioms actual_frame_suffices
#print axioms from_radial_and_six
#check High.high_only
#print axioms High.lower
#print axioms High.high_only
#print axioms High.pair_six
#check High.from_low
#print axioms High.from_low

/- The new construction uses its own points. No condition from the
low-order criterion above is a premise of this assertion. -/
namespace SphericalDesigns.ManuscriptChecks
open MeasureTheory

theorem all_polynomials_953 :
    ∃ s : Finset Sphere2, s.card = 910116 ∧
      ∀ p : MvPolynomial (Fin 3) ℝ, p.totalDegree ≤ 953 →
        (1 / 910116 : ℝ) * (∑ y ∈ s, MvPolynomial.eval (fun i => y.val i) p) =
          ∫ y : Sphere2, MvPolynomial.eval (fun i => y.val i) p ∂normalizedArea := by
  have h : HasSquareDesign 953 := Dense.C954.done.design
  obtain ⟨s, n, e⟩ := (hasSquareDesign_iff_paper _).mp h
  have c : s.card = 910116 := n
  refine ⟨s, c, fun p hp => ?_⟩
  have r := e p hp
  rw [c, ← integral_normalizedArea] at r
  push_cast at r
  exact r

#print axioms Dense.C954.done
#print axioms all_polynomials_953
end SphericalDesigns.ManuscriptChecks
