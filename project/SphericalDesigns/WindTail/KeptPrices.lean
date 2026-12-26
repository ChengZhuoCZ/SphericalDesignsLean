import SphericalDesigns.WindTail.Populations
import SphericalDesigns.WindTail.RetainedFrame

/-! Connecting the bin coefficients to the real four-coordinate table on
the kept region. A possible half-turn tie uses the same two primary orders. -/
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar
open SphericalDesigns.Construction.Staggered
noncomputable section
set_option maxHeartbeats 800000

lemma kept_rates {m d q : ℕ} {w : ℝ} (lev : 45 ≤ d) (high : 310 ≤ m)
    (lo : 1478/1000*w < q) (keep : (m:ℝ)/(144/125) ≤ w) :
    (∀ u v, pairWeight d q m u v = 0.6) ∨
      (¬ (m:ℝ)/w < 324/1000 ∧
      pairWeight d q m true false = 0.16 ∧ pairWeight d q m false false = 0.082 ∧
      pairWeight d q m true true = -0.194 ∧ pairWeight d q m false true = -0.091) := by
  have mh : (310:ℝ) ≤ m := by exact_mod_cast high
  have wp : 0 < w := by linarith
  have ql : 390 ≤ q := by exact_mod_cast (show (390:ℝ) ≤ q by linarith)
  have ml : 100*m < 78*q := by exact_mod_cast (show 100*(m:ℝ) < 78*q by linarith)
  have rad := radius_small (q:=q) (m:=m) (by omega) (by omega)
  have rp : radius q m ≠ 0 := by omega
  have near : nearRule d q (radius q m) ↔ 100*m ≤ 22*q := by
    rw [nearRule, if_neg (by omega : d ≠ 1)]
    omega
  by_cases h : 100*m ≤ 22*q
  · left
    have eq : m = radius q m := by omega
    intro u v
    simp only [pairWeight, if_neg rp, if_pos (near.mpr h), nearestWeight, if_pos eq]
  right
  have bound : ¬ (m:ℝ)/w < 324/1000 := by
    intro sm
    have e : (m:ℝ) < 324/1000*w := (div_lt_iff₀ wp).mp sm
    exact h (by exact_mod_cast (show 100*(m:ℝ) ≤ 22*q by linarith only [e,wp,lo]))
  have pri : m = radius q m ∨ m = q - radius q m := by omega
  have big : ¬ radius q m ≤ 66 := by omega
  refine ⟨bound,?_⟩
  simp [pairWeight, rp, mt near.mp h, pri, pairRate, big, show ¬ d ≤ 44 by omega]

lemma kept_coefficients {m d q : ℕ} {w h : ℝ} (lev : 45 ≤ d) (high : 310 ≤ m)
    (lo : 1478/1000*w < q) (keep : (m:ℝ)/(144/125) ≤ w)
    (bot : 997/1000*(h*w) ≤ 4*q) (top : 4*(q:ℝ) ≤ 1003/1000*(h*w)) :
    let c := decide ((m:ℝ)/w < 324/1000)
    h*w * boundR c 0 ≤ 4*q * pairWeight d q m true false ∧
    h*w * boundR c 1 ≤ 4*q * pairWeight d q m false false ∧
    h*w * boundR c 2 ≤ 4*q * pairWeight d q m true true ∧
    h*w * boundR c 3 ≤ 4*q * pairWeight d q m false true := by
  have nn : 0 ≤ (q:ℝ) := Nat.cast_nonneg _
  intro c
  rcases kept_rates lev high lo keep with common | ⟨s,a,b,e,f⟩
  · cases c <;> norm_num [boundR, boundN, common] <;>
      (repeat' constructor) <;> linarith only [bot,top,nn]
  · have cf : c = false := decide_eq_false s
    rw [cf,a,b,e,f]
    norm_num [boundR,boundN]
    refine ⟨?_,?_,?_,?_⟩ <;> linarith only [bot,top]

lemma kept_score {m d q : ℕ} {w h : ℝ} (lev : 45 ≤ d) (high : 310 ≤ m)
    (lo : 1478/1000*w < q) (keep : (m:ℝ)/(144/125) ≤ w)
    (bot : 997/1000*(h*w) ≤ 4*q) (top : 4*(q:ℝ) ≤ 1003/1000*(h*w))
    (x v y u : ℂ) :
    h * (w * ∑ i : Fin 4, boundR (decide ((m:ℝ)/w < 324/1000)) i * ‖pack2 x v y u i‖^2)
      ≤ signedRow d q q m x v y u := by
  obtain ⟨a,b,c,e⟩ := kept_coefficients lev high lo keep bot top
  rw [signedRow, if_neg (by omega : ¬(d = 0 ∨ d = 40)), Fin.sum_univ_four]
  rw [show pack2 x v y u 0 = (x+y)/2 by rfl, show pack2 x v y u 1 = (v+u)/2 by rfl,
      show pack2 x v y u 2 = (x-y)/2 by rfl, show pack2 x v y u 3 = (v-u)/2 by rfl]
  unfold pairScore
  linarith only [mul_le_mul_of_nonneg_right a (sq_nonneg ‖(x+y)/2‖),
                 mul_le_mul_of_nonneg_right b (sq_nonneg ‖(v+u)/2‖),
                 mul_le_mul_of_nonneg_right c (sq_nonneg ‖(x-y)/2‖),
                 mul_le_mul_of_nonneg_right e (sq_nonneg ‖(v-u)/2‖)]

end
end SphericalDesigns.Mask.Tail
