import SphericalDesigns.Dense.Tariff

/-! Diagonal minorants for a whole residue class, including ties at
half the population and the class containing the meridian mean. -/
namespace SphericalDesigns.Dense
open Construction.Staggered
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def keys (q r : ℕ) (n d : Bool) (k : ℤ) :=
  if cheap q r then nearest k else
    largest (rates n).avg (rates n).loss (rates n).tail (if d then -1 else 0) k

def score (q m : ℕ) (n : Bool) (x y : ℂ) :=
  cost q m n false * ‖(x+y)/2‖^2 + cost q m n true * ‖(x-y)/2‖^2

lemma keys_fit (q r K : ℕ) (n d : Bool) : Fits (classKeys K) (keys q r n d) := by
  unfold keys
  by_cases u : cheap q r
  · simpa only [if_pos u] using nearest_fit K
  simp only [if_neg u]
  exact two_prices K (rates_valid n).1 _ (by split <;> simp)

variable {q m r : ℕ} {k : ℤ}

lemma cost_mid (t : ¬cheap q m) (n d : Bool) :
    cost q m n d ≤ if d then -(rates n).loss else (rates n).avg := by
  rw [cost,if_neg t]
  split
  · exact le_rfl
  have a : (-0.39:ℝ) ≤ if d then -(rates n).loss else (rates n).avg := by
    cases n <;> cases d <;> norm_num [rates]
  refine le_trans ?_ a
  split
  · norm_num
  · linarith only [penalty_pos m q]

lemma high_freq (hr : 2*r ≤ q) (hm : m = ((r:ℤ)+k*q).natAbs)
    (e : ¬(k = 0 ∨ k = -1)) : q+r ≤ m := by
  by_cases j : k=1
  · rw [hm,j];simp;omega
  have v := far_size k q r (by rw [Int.abs_eq_natAbs];omega)
  omega

theorem score_le (a : 13 ≤ q) (b : 2*r ≤ q) (hm : m = ((r:ℤ)+k*q).natAbs)
    (n : Bool) (x y : ℂ) :
    score q m n x y ≤
      keys q r n false k * ‖(x+(-1:ℂ)^k*y)/2‖^2 +
      keys q r n true k * ‖(x-(-1:ℂ)^k*y)/2‖^2 := by
  let v := (-1:ℂ)^k*y
  have ident : ‖(x+y)/2‖^2+‖(x-y)/2‖^2 = ‖(x+v)/2‖^2+‖(x-v)/2‖^2 := by
    have un : ‖v‖ = ‖y‖ := by simp [v,norm_zpow]
    have e := sum_half_energy x v
    rw [un,sum_half_energy x y] at e
    linarith only [e]
  simp only [score,keys,Bool.false_eq_true,if_true,if_false]
  by_cases u : cheap q r
  · rw [if_pos u,if_pos u,←mul_add,←show ‖(x+y)/2‖^2+‖(x-y)/2‖^2 =
      ‖(x+(-1:ℂ)^k*y)/2‖^2+‖(x-(-1:ℂ)^k*y)/2‖^2 from ident,mul_add]
    exact add_le_add
      (mul_le_mul_of_nonneg_right (cost_nearest a b u hm n false) (sq_nonneg _))
      (mul_le_mul_of_nonneg_right (cost_nearest a b u hm n true) (sq_nonneg _))
  obtain ⟨hr,w,z,_⟩ := other_left a b u
  simp only [if_neg u]
  by_cases p : k=0 ∨ k = -1
  · have t : ¬cheap q m := by
      rcases (primary_iff hr b hm).mpr p with j|j <;> rw [j] <;> assumption
    refine (add_le_add (mul_le_mul_of_nonneg_right (cost_mid t n false) (sq_nonneg _))
      (mul_le_mul_of_nonneg_right (cost_mid t n true) (sq_nonneg _))).trans_eq ?_
    rcases p with p|p
    · simp [p,largest]
    · simp [p,largest,sub_eq_add_neg,add_comm]
  have f : ¬nextTo q m := fun h => z ((threshold q (high_freq b hm p)).2.2 h)
  rw [cost_far f,cost_far f,←mul_add,ident,mul_add]
  have y : (rates n).tail = 100 := by cases n <;> rfl
  rw [←y]
  exact add_le_add
    (mul_le_mul_of_nonneg_right (secondary_le (rates_valid n) hr b hm (.inl rfl) p) (sq_nonneg _))
    (mul_le_mul_of_nonneg_right (secondary_le (rates_valid n) hr b hm (.inr rfl) p) (sq_nonneg _))

end
end SphericalDesigns.Dense
