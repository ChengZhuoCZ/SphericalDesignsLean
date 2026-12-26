import SphericalDesigns.Aliases.Bound

/-! A summable allowance for the unreserved part of any one
polygon, with at most four polygons per level. -/
namespace SphericalDesigns.Construction.Aliases
open Finset Real
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 24576
set_option exponentiation.threshold 1800

def least (d : ℕ) :=
  if d < 6 then 13 else if d = 6 then 60 else if d = 7 then 68 else
    if d < 10 then 77 else if d < 21 then 93 else 5*(d+1)

def fee (d : ℕ) : ℝ :=
  if d < 6 then 1/10^7 else if d = 6 then 17/10^5 else if d = 7 then 4/10^5 else
    if d < 10 then 8/10^6 else if d < 21 then 21/10^7 else 2/10^7*(1/2)^(d-21)

lemma least_min (d : ℕ) : 13 ≤ least d := by unfold least;split_ifs <;> omega
lemma fee_nonneg (d : ℕ) : 0 ≤ fee d := by unfold fee;split_ifs <;> positivity

lemma monotone {p q : ℕ} {r : ℝ} (pr : 0 ≤ r) (b : r ≤ (84/100:ℝ)^2)
    (l : 13 ≤ p) (h : p ≤ q) : 5*q*r^q ≤ 5*p*r^p := by
  induction q,h using Nat.le_induction with
  | base => exact le_rfl
  | succ j hj ih =>
    have v : (13:ℝ) ≤ j := by exact_mod_cast l.trans hj
    rw [pow_succ',←mul_assoc]
    push_cast
    refine le_trans ?_ ih
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    linarith only [v,mul_le_mul_of_nonneg_left b (by positivity : 0 ≤ 5*((j:ℝ)+1))]

lemma beyond (k : ℕ) :
    5 * ((5*(k+21+1):ℕ):ℝ) * ((84/100:ℝ)^2)^(5*(k+21+1)) ≤
      (2/10^7*(1/2)^k)^2 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [show 5*(k+1+21+1) = 5*(k+21+1)+5 by omega,pow_add,pow_succ (1/2:ℝ) k]
    push_cast at ih ⊢
    have l := mul_le_mul_of_nonneg_right (Nat.cast_nonneg (α:=ℝ) k)
      (by positivity : 0 ≤ ((84/100:ℝ)^2)^(5*(k+21+1)))
    have p : 0 ≤ ((84/100:ℝ)^2)^(5*(k+21+1)) := by positivity
    linarith only [ih,l,p]

lemma at_least (d : ℕ) : 5*(least d:ℝ)*(rate d^2)^(start d (least d)) ≤ (fee d)^2 := by
  by_cases h : d < 21
  · unfold least rate start fee
    split_ifs <;> first | omega | norm_num
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_gt h)
    rw [add_comm]
    simpa only [least,rate,start,fee,if_neg (by omega : ¬k+21<6),
      if_neg (by omega : ¬k+21=6),if_neg (by omega : ¬k+21=7),
      if_neg (by omega : ¬k+21<10),if_neg (by omega : ¬k+21<21),Nat.add_sub_cancel] using beyond k

lemma fee_bound {d q : ℕ} (p : least d ≤ q) :
    5*(q:ℝ)*(rate d^2)^(start d q) ≤ (fee d)^2 := by
  refine le_trans ?_ (at_least d)
  obtain ⟨a,b⟩ := rate_bounds d
  by_cases l : d < 6
  · rw [start,start,if_pos l,if_pos l,pow_mul,pow_mul]
    have v := pow_le_pow_left₀ a b 2
    exact monotone (by positivity) ((pow_le_of_le_one (sq_nonneg _) (v.trans (by norm_num))
      (by decide : (2:ℕ) ≠ 0)).trans v) (least_min _) p
  · rw [start,start,if_neg l,if_neg l]
    exact monotone (sq_nonneg _) (pow_le_pow_left₀ a b 2) (least_min _) p

theorem allowance {t d q : ℕ} {θ : ℝ} (φ : ℝ)
    (p : least d ≤ q) (h : cone (t+1) d q θ) :
    ‖residual t d q θ φ‖ ≤ fee d :=
  le_of_sq_le_sq ((bound ((least_min d).trans p) h φ).trans (fee_bound p)) (fee_nonneg d)

lemma fee_sum (n : ℕ) : 4 * ∑ d ∈ range n, fee d ≤ 12/10000 := by
  have u := sum_le_sum_of_subset_of_nonneg (f:=fee)
    (range_mono (Nat.le_add_left n 21)) (fun _ _ _ => fee_nonneg _)
  rw [sum_range_add] at u
  have a : ∑ d ∈ range 21, fee d ≤ 28/10^5 := by
    norm_num [sum_range_succ,fee]
  have b : ∑ k ∈ range n, fee (21+k) ≤ 4/10^7 := by
    have eq : ∀ k, fee (21+k) = 2/10^7*(1/2:ℝ)^k := by
      intro k
      unfold fee
      split_ifs <;> first | omega | rw [Nat.add_sub_cancel_left]
    simp only [eq,←mul_sum]
    have z := @geom_sum_Ico_le_of_lt_one ℝ _ _ _ (1/2) 0 n (by norm_num) (by norm_num)
    rw [show Ico 0 n = range n by ext; simp,pow_zero] at z
    linarith only [z]
  linarith only [a,b,u]

end
end SphericalDesigns.Construction.Aliases

