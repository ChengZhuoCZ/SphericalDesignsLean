import SphericalDesigns.Dense.Native
import SphericalDesigns.Dense.Angles

/-! Compare the integer weights for the endpoints of a band with
the actual angular prices at any order of that band. -/
namespace SphericalDesigns.Dense
open Construction.Staggered
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

lemma price_eq (q h : ℕ) :
    price q h =
    if cheap q h then
      ⟨60*(q:ℤ),60*(q:ℤ),60*(q:ℤ),60*(q:ℤ),0,0⟩
    else if dual q h then
      ⟨27*(q:ℤ),-39*(q:ℤ),13*(q:ℤ),0,0,-16*(q:ℤ)⟩
    else
      let z : ℤ := if nextTo q h then -375 else -10000*paperPenalty h q
      ⟨z*q,z*q,0,0,z*q,z*q⟩ := by
  simp only [price,cheap,dual,nextTo,beq_iff_eq,Bool.and_eq_true,bne_iff_ne,decide_eq_true_eq,
    paperPenalty,rounded,Int.natCast_pow]

def budget (q h m : ℕ) (v u s t : ℝ) :=
  100*(q:ℝ)*(cost q h true false * v^2+cost q h true true * u^2 +
    (cost q h false false * ((m:ℝ)*s)^2+cost q h false true * ((m:ℝ)*t)^2))

variable {l m h q : ℕ}

lemma budget_mono (w : m ≤ h) (q : ℕ) (v u s t : ℝ) :
    budget q h m v u s t ≤ budget q m m v u s t := by
  unfold budget
  exact mul_le_mul_of_nonneg_left (add_le_add
    (add_le_add
      (mul_le_mul_of_nonneg_right (cost_mono q w _ _) (sq_nonneg _))
      (mul_le_mul_of_nonneg_right (cost_mono q w _ _) (sq_nonneg _)))
    (add_le_add
      (mul_le_mul_of_nonneg_right (cost_mono q w _ _) (sq_nonneg _))
      (mul_le_mul_of_nonneg_right (cost_mono q w _ _) (sq_nonneg _)))) (by positivity)

lemma pay_le (a : l ≤ m) (b : m ≤ h) (q : ℕ) (v u s t : ℝ) :
    pay (price q h) l h v u s t ≤ budget q m m v u s t := by
  apply le_trans _ (budget_mono b q v u s t)
  have y : (l:ℝ)^2 ≤ (m:ℝ)^2 := by exact_mod_cast Nat.pow_le_pow_left a 2
  have z : (m:ℝ)^2 ≤ (h:ℝ)^2 := by exact_mod_cast Nat.pow_le_pow_left b 2
  have ys := mul_le_mul_of_nonneg_right y (by positivity : 0 ≤ (q:ℝ)*s^2)
  have yt := mul_le_mul_of_nonneg_right y (by positivity : 0 ≤ (q:ℝ)*t^2)
  have zs := mul_le_mul_of_nonneg_right z (by positivity : 0 ≤ (q:ℝ)*s^2)
  have zt := mul_le_mul_of_nonneg_right z (by positivity : 0 ≤ (q:ℝ)*t^2)
  have zs' := mul_le_mul_of_nonneg_left zs (Nat.cast_nonneg (α:=ℝ) (paperPenalty h q))
  have zt' := mul_le_mul_of_nonneg_left zt (Nat.cast_nonneg (α:=ℝ) (paperPenalty h q))
  rw [price_eq]
  simp only [pay,budget,weighted,cost,rates,Bool.false_eq_true,if_true,if_false]
  split_ifs <;> push_cast <;> linarith only [ys,yt,zs,zt,zs',zt']

lemma budget_eq (m q p : ℕ) (v u s t y z : ℝ)
    (a : (m:ℝ)*s = y+z) (b : (m:ℝ)*t = y-z) :
    budget q m m (flipSign p*v+flipSign p*u) (flipSign p*v-flipSign p*u) s t =
      100 * (packet q m true v u+packet q m false y z) := by
  rw [budget,←mul_add,←mul_sub,mul_pow,mul_pow,show flipSign p^2=1 from by rw [sq,flipSign_sq],a,b]
  unfold packet;ring

end
end SphericalDesigns.Dense
