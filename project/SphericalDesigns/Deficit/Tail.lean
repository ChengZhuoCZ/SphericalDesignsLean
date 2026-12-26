import SphericalDesigns.Deficit.Series

namespace SphericalDesigns.Construction.Deficit
open Real Finset PolarSinc
noncomputable section
set_option maxHeartbeats 1200000

variable {z t : ℝ}

lemma avg_le (p : |z+t| ≤ 3/5) (m : |z-t| ≤ 3/5) (k : ℕ) :
    |avg z t k| ≤ (3/5)^k := by
  unfold avg
  rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2),div_le_iff₀ (by norm_num)]
  refine (abs_add_le ..).trans ?_
  rw [abs_pow,abs_pow]
  linarith only [pow_le_pow_left₀ (abs_nonneg _) p k, pow_le_pow_left₀ (abs_nonneg _) m k]

lemma slope_le (p : |z+t| ≤ 3/5) (m : |z-t| ≤ 3/5) (ht : 0 < t) (k : ℕ) :
    |slope z t (k+1)| ≤ ((k:ℝ)+1)*(3/5)^k := by
  have h : |z| ≤ 3/5 := by rw [abs_le] at *; constructor <;> linarith
  induction k with
  | zero => norm_num [slope_succ _ _ ht,avg_zero,slope_zero]
  | succ k ih =>
    rw [slope_succ _ _ ht]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul]
    have e := mul_le_mul h ih (abs_nonneg _) (by norm_num)
    push_cast
    linarith only [e,avg_le p m (k+1),pow_succ (3/5:ℝ) k,
      congrArg (fun x : ℝ => (k:ℝ)*x) (pow_succ (3/5:ℝ) k)]

lemma major (k : ℕ) :
    8*(2*((k+32:ℕ):ℝ)+1)*(3/5:ℝ)^(2*(k+32)) ≤
      (8*65*(3/5:ℝ)^64)*(1/2)^k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [Nat.succ_add, Nat.mul_succ, pow_add, pow_succ (1/2:ℝ), ←mul_assoc _ _ (1/2:ℝ)]
    push_cast at ih ⊢
    refine le_trans ?_ (mul_le_mul_of_nonneg_right ih (by norm_num : 0 ≤ (1/2:ℝ)))
    have q : 0 ≤ (3/5:ℝ)^(2*(k+32)) := by positivity
    nlinarith only [q,mul_nonneg (Nat.cast_nonneg (α:=ℝ) k) q]

lemma cut {f : ℕ → ℝ} {v : ℝ} (s : HasSum f v)
    (b : ∀ n, |f n| ≤ 8*(2*(n:ℝ)+1)*(3/5:ℝ)^(2*n)) :
    |v - ∑ n ∈ range 32, f n| ≤ 1/10^11 := by
  have h := (hasSum_nat_add_iff' 32).mpr s
  have g := (hasSum_geometric_of_lt_one (by norm_num : 0 ≤ (1/2:ℝ)) (by norm_num)).mul_left
    (8*65*(3/5:ℝ)^64)
  have a := h.norm_le_of_bounded g (fun k => by
    rw [Real.norm_eq_abs]; exact (b _).trans (major k))
  rw [Real.norm_eq_abs] at a
  exact a.trans (by norm_num)

def rPart (z t : ℝ) := ∑ n ∈ range 32, (pc n:ℝ)*avg z t (2*n)
def pPart (z t : ℝ) := ∑ n ∈ range 32, (pc (n+1):ℝ)*slope z t (2*n+1)

lemma r_close (p : |z+t| ≤ 3/5) (m : |z-t| ≤ 3/5) :
    |R z t - rPart z t| ≤ 1/10^11 := by
  have a := cut (series_R (p.trans_lt (by norm_num)) (m.trans_lt (by norm_num))) (by
    intro n
    rw [abs_mul,mul_assoc]
    exact mul_le_mul (wBound n) ((avg_le p m _).trans
      (le_mul_of_one_le_left (by positivity) (by simp))) (abs_nonneg _) (by norm_num))
  convert a using 3
  unfold rPart
  refine sum_congr rfl ?_
  intro n hn
  have := mem_range.mp hn
  rw [weighted, first49 n (by omega)]

lemma p_close (p : |z+t| ≤ 3/5) (m : |z-t| ≤ 3/5) (ht : 0 < t) :
    |P z t - pPart z t| ≤ 1/10^11 := by
  have a := cut (series_P (p.trans_lt (by norm_num)) (m.trans_lt (by norm_num))) (by
    intro n
    rw [abs_mul,mul_assoc]
    convert mul_le_mul (wBound (n+1)) (slope_le p m ht (2*n)) (abs_nonneg _) (by norm_num) using 1
    push_cast; rfl)
  convert a using 3
  unfold pPart
  refine sum_congr rfl ?_
  intro n hn
  have := mem_range.mp hn
  rw [weighted, first49 (n+1) (by omega)]

end
end SphericalDesigns.Construction.Deficit
