import SphericalDesigns.Dense.Through374
import SphericalDesigns.Dense.Charts.C999
import SphericalDesigns.UniformConclusion
import SphericalDesigns.Printed

/-! Independent checks at the interfaces of the printed ranges and
the proof ranges, using their individual proofs. -/
open MeasureTheory
namespace SphericalDesigns.ManuscriptChecks

example : HasSquareDesign 1 := degree_one
example : HasSquareDesign 9 := squareDesign_one_to_nine 9 (by decide) (by decide)
example : HasSquareDesign 10 := Orbits.Degree010.design
example : HasSquareDesign 100 := Orbits.Degree100.design
example : HasSquareDesign 101 := Orbits.Degree101.design
example : HasSquareDesign 125 := Orbits.Degree125.design
example : HasSquareDesign 126 := Dense.C127.done.design
example : HasSquareDesign 256 := Dense.C257.done.design
example : HasSquareDesign 257 := Dense.C258.done.design
example : HasSquareDesign 300 := Dense.C301.done.design
example : HasSquareDesign 301 := Dense.C302.done.design

theorem final_finite : HasSquareDesign 998 := Dense.C999.done.design
example : HasSquareDesign 999 := squareDesign_from_999 999 (by decide)
example : HasSquareDesign 1000 := squareDesign_from_999 1000 (by decide)

theorem upper_join (t : ℤ) (ht : 998 ≤ t) :
    ∃ x : Fin ((t.toNat + 1)^2) → Sphere2, Function.Injective x ∧
      ∀ p : MvPolynomial (Fin 3) ℝ, (p.totalDegree : ℤ) ≤ t →
        (1 / ((t : ℝ) + 1)^2) *
            ∑ j, MvPolynomial.eval (fun k => (x j).val k) p =
          (1 / (4 * Real.pi)) *
            ∫ y : Sphere2, MvPolynomial.eval (fun k => y.val k) p ∂area := by
  have w : HasSquareDesign t.toNat := by
    by_cases e : t = 998
    · rw [e];exact final_finite
    exact squareDesign_from_999 _ (by omega)
  obtain ⟨x, inj, h⟩ := w
  exact ⟨x, inj, h.printed (by omega : 1 ≤ t)⟩

#print axioms final_finite
#print axioms upper_join
end SphericalDesigns.ManuscriptChecks
