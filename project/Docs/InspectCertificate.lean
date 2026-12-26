import SphericalDesigns.Dense.Charts.C999
import SphericalDesigns.Dense.Conclusion
import SphericalDesigns.Restrictions

/-!
Inspect both parities of the largest instance, including the last tested
row and the connection of both banks to the same geometric chart.
-/
namespace SphericalDesigns.ManuscriptChecks
open Dense MeasureTheory
set_option maxRecDepth 131072

#print During
#print Passed
#print Ready
#print Completed
#print Q9990.row499
#print Q9991.row498
#print C999.even
#print C999.odd
#print C999.done

/-- A direct specialization of the largest finite certificate. -/
theorem last_count :
    ∃ s : Finset Sphere2, s.card = 998001 ∧
      ∀ f ∈ degreeRestrictions 998,
        (1 / 998001 : ℝ) * (∑ y ∈ s, f y) = ∫ y, f y ∂normalizedArea := by
  have h : HasSquareDesign 998 := C999.done.design
  obtain ⟨s, n, e⟩ := (hasSquareDesign_iff_restrictions 998 (by decide)).mp h
  have n' : (s.card : ℤ) = 998001 := by norm_num at n; exact n
  refine ⟨s, by exact_mod_cast n', fun f hf => ?_⟩
  have r := e f hf
  norm_num at r ⊢
  exact r

#print axioms verify_steps
#print axioms Q9990.row499
#print axioms Q9991.row498
#print axioms C999.rows
#print axioms Q9991.certified
#print axioms C999.geometry
#print axioms C999.moments
#print axioms C999.done
#print axioms last_count
end SphericalDesigns.ManuscriptChecks
