import SphericalDesigns.Arc.Uniform
import Mathlib.Data.Rat.Floor

/-! Exact rational coefficients of the two Taylor channels. The
power recurrence is also used when the half-width is zero. -/
namespace SphericalDesigns.Construction.Gram
open Finset Arc Bessel
set_option maxHeartbeats 1500000
set_option maxRecDepth 24000

def accum {α : Type} [AddZeroClass α] (f : ℕ → α) : ℕ → α
  | 0 => 0
  | p+1 => accum f p + f p

lemma accum_eq {α : Type} [AddCommMonoid α] (f : ℕ → α) (n : ℕ) :
    accum f n = ∑ p ∈ range n, f p := by
  induction n with
  | zero => simp [accum]
  | succ n ih => rw [accum,ih,sum_range_succ]

def powerQ (z s : ℚ) : ℕ → Bool → ℚ
  | 0, i => if i then 0 else 1
  | p+1, i => z*powerQ z s p i + (if i then 1 else s^2)*powerQ z s p (!i)

def bQ (p : ℕ) := (1001/1000:ℚ)^p/p.factorial
def eta (e : Bool) := if e then (1/1000:ℚ) else 0
def middle (d : ℕ) (i : Bool) (p : ℕ) :=
  (powerQ 0 (lQ d) p i+powerQ 0 (uQ d) p i)/2

def gQ (d : ℕ) (i : Bool) (p : ℕ) := bQ p*middle d i p
def hQ (d : ℕ) (e i : Bool) (p : ℕ) :=
  bQ p*(powerQ (zQ d) (uQ d) p i - middle d i p +
    eta e*(zQ d+uQ d)^p/spanQ (lQ d) i)
def widthQ (d : ℕ) (e i : Bool) := accum (hQ d e i) 15

def floor (q : ℚ) : ℤ := q.num/q.den
def g (d : ℕ) (i : Bool) (p : ℕ) := floor (10^60*gQ d i p)

noncomputable section
lemma power_cast (z s : ℚ) (p : ℕ) (i : Bool) :
    (powerQ z s p i:ℝ) = power z s p i := by
  induction p generalizing i with
  | zero => cases i <;> simp [powerQ,power]
  | succ p ih =>
    cases i <;> simp only [powerQ,Arc.step,Bool.false_eq_true,if_false,if_true,
      Rat.cast_add,Rat.cast_mul,Rat.cast_pow,Rat.cast_one,ih]

lemma b_cast (p : ℕ) : (bQ p:ℝ) = b p := by
  norm_num [bQ,b,B,Transition.inflation]

lemma eta_cast (e : Bool) : (eta e:ℝ) = epsilon e := by
  cases e <;> norm_num [eta,epsilon]

lemma middle_cast (d : ℕ) (i : Bool) (p : ℕ) : (middle d i p:ℝ) = (box d).mid p i := by
  simp [middle,Box.mid,box,power_cast]

lemma g_cast (d : ℕ) (i : Bool) (p : ℕ) : (gQ d i p:ℝ) = (box d).g i p := by
  rw [gQ,Rat.cast_mul,b_cast,middle_cast,Box.g]

lemma h_cast (d : ℕ) (e i : Bool) (p : ℕ) :
    (hQ d e i p:ℝ) = (box d).h i (epsilon e) p := by
  simp only [hQ,Rat.cast_mul,Rat.cast_add,Rat.cast_sub,Rat.cast_div,Rat.cast_pow,b_cast,
    power_cast,middle_cast,eta_cast,span_cast,Box.h,Box.spread,box]

lemma width_cast (d : ℕ) (e i : Bool) :
    (widthQ d e i:ℝ) = ∑ p ∈ count, (box d).h i (epsilon e) p := by
  simp only [widthQ,accum_eq,Rat.cast_sum,h_cast,count]

lemma floor_error (q : ℚ) : |(floor q:ℝ)-(q:ℝ)| ≤ 1 := by
  have l : ((⌊q⌋:ℤ):ℝ) ≤ (q:ℝ) := by exact_mod_cast Int.floor_le q
  have h : (q:ℝ) < ((⌊q⌋:ℤ):ℝ)+1 := by exact_mod_cast Int.lt_floor_add_one q
  rw [show floor q = ⌊q⌋ from Rat.floor_def'.symm,abs_le]
  constructor <;> linarith only [l,h]

lemma g_error (d : ℕ) (i : Bool) (p : ℕ) : |(g d i p:ℝ)/10^60-(box d).g i p| ≤ 1/10^60 := by
  have h := floor_error (10^60*gQ d i p)
  change |(g d i p:ℝ)-((10^60*gQ d i p:ℚ):ℝ)| ≤ 1 at h
  rw [Rat.cast_mul,g_cast,abs_le] at h
  push_cast at h
  rw [abs_le]
  constructor <;> linarith! only [h.1,h.2]

end
end SphericalDesigns.Construction.Gram
