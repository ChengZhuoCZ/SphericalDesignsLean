import SphericalDesigns.Gram.Columns

/-! Fifteen normalized derivative columns and two nominal columns.
Every rounded sample uses a 10⁻⁴⁸ grid. No square root is needed. -/
namespace SphericalDesigns.Construction.Gram
open Finset Arc
set_option maxHeartbeats 2100000
set_option maxRecDepth 24000
set_option exponentiation.threshold 1800

def raw (d : ℕ) (G : Jets) (e : Bool) (p i : ℕ) :=
  if p < 15 then 10^60*y d G e p i else
    accum (fun k => g d (p == 16) k*y d G e k i) 15

def reducer : ℤ := 2^570/10^117
def sample (d : ℕ) (G : Jets) (e : Bool) (p i : ℕ) := reducer * raw d G e p i / 2^570

variable {d p i : ℕ} {G : Jets}

lemma raw_bound (hd : d < 304) (G : Jets) (e : Bool) (hp : p < 17) (i : ℕ) :
    |raw d G e p i| < 2^570 := by
  unfold raw
  split
  · next k =>
    exact (Moments.times (by norm_num : |(10:ℤ)^60| ≤ 10^60) (y_bound hd G e (by omega) i)).trans_lt
      (by norm_num)
  · rw [accum_eq]
    refine (abs_sum_le_sum_abs ..).trans_lt ((sum_le_sum
      (g:=fun _ => (3*10^60:ℤ)*(5000*10^105)) ?_).trans_lt ?_)
    · intro k h
      have u := mem_range.mp h
      exact Moments.times (integer_g_bound hd _ (by omega)) (y_bound hd G e (by omega) i)
    · norm_num

lemma reducer_bound : 0 ≤ reducer ∧ reducer ≤ 2^182 := by decide +kernel

lemma fit {x : ℤ} (u : |x| < 2^570) : |reducer*x| < 2^760 := by
  have r := reducer_bound
  exact (Moments.times (abs_of_nonneg r.1 ▸ r.2 : |reducer| ≤ 2^182) u.le).trans_lt
    (by norm_num)

lemma round_bound {x : ℤ} (u : |x| < 2^570) :
    |10^117*(reducer*x/2^570) - x| ≤ 2*10^117 := by
  rw [abs_lt] at u
  rw [abs_le]
  norm_num [reducer] at u ⊢
  constructor <;> omega

noncomputable section

def column (d : ℕ) (e : Bool) (p i : ℕ) :=
  if p < 15 then Y d e p i else combination ((box d).g (p == 16)) (fun k => Y d e k i)

def approx (d : ℕ) (G : Jets) (e : Bool) (p i : ℕ) := (sample d G e p i:ℝ)/10^48

lemma Accurate.product (a : Accurate d G) (e b : Bool) (hp : p ≤ 14) (hi : i ≤ 2160) :
    |((g d b p*y d G e p i:ℤ):ℝ)/10^165 - (box d).g b p*Y d e p i| ≤ 1/10^55 := by
  have v : |(y d G e p i:ℝ)/10^105| ≤ 5000 := by
    have r := (Int.cast_le (R:=ℝ)).mpr (y_bound a.small G e hp i)
    push_cast at r
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 10^105)]
    exact (div_le_iff₀ (by norm_num)).mpr (by linarith only [r])
  rw [Int.cast_mul,show (g d b p:ℝ)*y d G e p i/10^165 - (box d).g b p*Y d e p i =
    ((g d b p:ℝ)/10^60-(box d).g b p)*((y d G e p i:ℝ)/10^105) +
      (box d).g b p*((y d G e p i:ℝ)/10^105-Y d e p i) by ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  exact (add_le_add (mul_le_mul (g_error d b p) v (abs_nonneg _) (by norm_num))
    (mul_le_mul (g_bound a.small b hp) (a.y_error e hp hi) (abs_nonneg _) (by norm_num))).trans
      (by norm_num)

lemma Accurate.raw_error (a : Accurate d G) (e : Bool) (hp : p < 17) (hi : i ≤ 2160) :
    |(raw d G e p i:ℝ)/10^165 - column d e p i| ≤ 2/10^54 := by
  unfold raw column
  split
  · next h =>
    rw [Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    rw [show (10:ℝ)^60*y d G e p i/10^165 = (y d G e p i:ℝ)/10^105 by ring]
    exact (a.y_error e (by omega) hi).trans (by norm_num)
  · rw [accum_eq,Int.cast_sum,Finset.sum_div,combination,count,←sum_sub_distrib]
    refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum
      (g:=fun _ => (1:ℝ)/10^55) ?_).trans ?_)
    · intro k h
      exact a.product e _ (Nat.le_of_lt_succ (mem_range.mp h)) hi
    · norm_num

theorem Accurate.sample_error (a : Accurate d G) (e : Bool) (hp : p < 17) (hi : i ≤ 2160) :
    |approx d G e p i - column d e p i| ≤ 3/10^48 := by
  have b := round_bound (raw_bound a.small G e hp i)
  change |10^117*sample d G e p i - raw d G e p i| ≤ 2*10^117 at b
  have u := (Int.cast_le (R:=ℝ)).mpr b
  push_cast at u
  have v := a.raw_error e hp hi
  unfold approx
  rw [abs_le] at u v ⊢
  constructor <;> linarith only [u.1,u.2,v.1,v.2]

lemma Accurate.column_bound (a : Accurate d G) (e : Bool) (hp : p < 17) (hi : i ≤ 2160) :
    |column d e p i| ≤ 200000 := by
  unfold column
  split
  · exact (a.Y_bound e (by omega) hi).trans (by norm_num)
  · unfold combination
    refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum
      (g:=fun _ => (2:ℝ)*5001) ?_).trans ?_)
    · intro k h
      have v := Nat.le_of_lt_succ (mem_range.mp h)
      rw [abs_mul]
      exact mul_le_mul (g_bound a.small _ v) (a.Y_bound e v hi) (abs_nonneg _) (by norm_num)
    · norm_num [count]

lemma Accurate.approx_bound (a : Accurate d G) (e : Bool) (hp : p < 17) (hi : i ≤ 2160) :
    |approx d G e p i| ≤ 10^6 := by
  have u := a.sample_error e hp hi
  have v := a.column_bound e hp hi
  rw [abs_le] at u v ⊢
  constructor <;> linarith only [u.1,u.2,v.1,v.2]

end
end SphericalDesigns.Construction.Gram
