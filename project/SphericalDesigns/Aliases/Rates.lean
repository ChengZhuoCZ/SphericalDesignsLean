import SphericalDesigns.GenericLaneRate
import Mathlib.Algebra.Order.Field.GeomSum

/-! Rates for the unreserved multiples of the actual polygon sizes.
Rounded constants are rational upper bounds, with an elementary
exponential estimate verified here. -/
namespace SphericalDesigns.Construction.Aliases
open Finset Real SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1800

def slope (d : ℕ) : ℝ := if d < 6 then 28/10 else if d < 10 then 1455/1000 else 142/100
def radius (d : ℕ) : ℝ := if d < 6 then 11/2 else 5/2
def rate (d : ℕ) : ℝ := if d < 6 then 48/100 else if d < 10 then 825/1000 else 84/100
def start (d q : ℕ) := if d < 6 then 2*q else q

lemma slope_pos (d : ℕ) : 0 < slope d := by unfold slope;split_ifs <;> norm_num
lemma radius_one (d : ℕ) : 1 ≤ radius d := by unfold radius;split <;> norm_num
lemma valid (d : ℕ) : 2 ≤ slope d * radius d := by unfold slope radius;split_ifs <;> norm_num
lemma rate_bounds (d : ℕ) : 0 ≤ rate d ∧ rate d ≤ 84/100 := by
  unfold rate;split_ifs <;> norm_num

lemma exp_upper {x : ℝ} (h : 0 < 1-x/256) : exp x ≤ (1/(1-x/256))^256 := by
  let a := x/256
  have u : 1-a ≤ exp (-a) := by linarith only [add_one_le_exp (-a)]
  have t : exp a ≤ 1/(1-a) := by
    apply (le_div_iff₀ h).mpr
    simpa only [←exp_add,add_neg_cancel,exp_zero] using mul_le_mul_of_nonneg_left u (exp_pos a).le
  have r := pow_le_pow_left₀ (exp_pos a).le t 256
  rwa [←exp_nat_mul,show ((256:ℕ):ℝ)*a = x by norm_num [a];ring] at r

lemma exp_rate (d : ℕ) :
    exp ((radius d-1/radius d)/slope d)/radius d^2 ≤ rate d ^ 2 := by
  have r := exp_upper (x:=(radius d-1/radius d)/slope d)
    (by unfold slope radius;split_ifs <;> norm_num)
  refine (div_le_div_of_nonneg_right r (sq_nonneg _)).trans ?_
  unfold slope radius rate
  split_ifs <;> norm_num

lemma min_start (d q : ℕ) : q ≤ start d q := by unfold start;split <;> omega

lemma geometric {q n k : ℕ} (hq : 13 ≤ q) {b : ℝ} (lo : 0 ≤ b) (hi : b ≤ (84/100:ℝ)^2)
    (S : Finset ℕ) (bound : ∀ m ∈ S, k ≤ m ∧ m < n ∧ (m = k ∨ k+q ≤ m)) :
    ∑ m ∈ S, b^m ≤ 5/4*b^k := by
  have u : b < 1 := hi.trans_lt (by norm_num)
  have sub : S ⊆ insert k (Ico (k+q) n) := by
    intro m h
    obtain ⟨_,c,l⟩ := bound m h
    exact mem_insert.mpr (l.imp_right fun t => mem_Ico.mpr ⟨t,c⟩)
  refine (sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => by positivity)).trans ?_
  rw [sum_insert (by simp;omega : k ∉ Ico (k+q) n)]
  refine (add_le_add le_rfl (geom_sum_Ico_le_of_lt_one lo u)).trans ?_
  have small : b^q ≤ ((84/100:ℝ)^2)^13 :=
    (pow_le_pow_left₀ lo hi _).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) hq)
  have a : b^q/(1-b) ≤ 1/4 := (div_le_iff₀ (by linarith)).mpr (by linarith only [hi,small])
  rw [pow_add,mul_div_assoc]
  linarith only [mul_le_mul_of_nonneg_left a (pow_nonneg lo k)]

end
end SphericalDesigns.Construction.Aliases

