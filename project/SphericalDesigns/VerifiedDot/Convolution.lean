import Mathlib.Algebra.Order.Ring.Abs
import SphericalDesigns.VerifiedDot.Block

/-! Signed convolution by one natural multiplication, with explicit
bounds ruling out carries in all coefficients that are read back. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 1300000

def padded (m : ℕ) (g : ℕ → ℤ) (j t : ℕ) :=
  if j ≤ t ∧ t-j < m then g (t-j) else 0

def conv (n m : ℕ) (f g : ℕ → ℤ) (t : ℕ) :=
  ∑ j ∈ range n, f j * padded m g j t

variable {K n m b a c : ℕ} {f g : ℕ → ℤ}

lemma shifted (K : ℕ) (g : ℕ → ℤ) (j : ℕ) (u : j < n) (m : ℕ) :
    zword K (n+m) (padded m g j) = (2^K)^j * zword K m g := by
  rw [zword,zword,mul_sum]
  let s := (range m).image (fun i => i+j)
  have e : s ⊆ range (n+m) := by
    intro k l
    obtain ⟨i,hi,rfl⟩ := mem_image.mp l
    simp only [mem_range] at hi ⊢;omega
  rw [←sum_subset e]
  · rw [show s = _ from rfl, sum_image (by
      intro i _ l _ h;exact Nat.add_right_cancel h)]
    apply sum_congr rfl
    intro i h
    rw [padded,if_pos (by have := mem_range.mp h; omega),Nat.add_sub_cancel,
      pow_add];ring
  · intro i _ h
    have d : ¬ (j ≤ i ∧ i-j < m) := by
      intro k
      exact h (mem_image.mpr ⟨i-j,mem_range.mpr k.2,Nat.sub_add_cancel k.1⟩)
    rw [padded,if_neg d,zero_mul]

theorem multiply (K n m : ℕ) (f g : ℕ → ℤ) :
    zword K n f * zword K m g = zword K (n+m) (conv n m f g) := by
  unfold zword conv
  simp only [sum_mul]
  rw [sum_comm (s:=range (n+m))]
  apply sum_congr rfl
  intro j h
  have e := shifted K g j (mem_range.mp h) m
  unfold zword at e
  rw [mul_assoc,←e,mul_sum]
  exact sum_congr rfl fun i _ => by ring

lemma padded_le (h : ∀ i < m, |g i| ≤ 2^c) (i t : ℕ) :
    |padded m g i t| ≤ 2^c := by
  unfold padded
  split
  · exact h _ (by tauto)
  · rw [abs_zero];positivity

lemma conv_bound (h : ∀ i < n, |f i| ≤ 2^a) (p : ∀ i < m, |g i| ≤ 2^c) (t : ℕ) :
    |conv n m f g t| ≤ n*((2:ℤ)^a*2^c) := by
  have e (j) (u : j ∈ range n) : |f j * padded m g j t| ≤ (2:ℤ)^a * 2^c := by
    rw [abs_mul]
    exact mul_le_mul (h j (mem_range.mp u)) (padded_le p j _) (abs_nonneg _) (by positivity)
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum e).trans ?_)
  rw [sum_const,card_range,nsmul_eq_mul]

def scalarProd (K n b : ℕ) (x y : ℤ) :=
  block K (n+n) b (n-1) 1 (x*y)

theorem scalar_eq (k : b+1 ≤ K) (fits : n*((2:ℤ)^a*2^c) < 2^b)
    (h : ∀ i < n, |f i| ≤ 2^a) (p : ∀ i < n, |g i| ≤ 2^c) (hn : 0 < n) :
    scalarProd K n b (zword K n f) (zword K n g) =
      ∑ j ∈ range n, f j * g (n-1-j) := by
  rw [scalarProd,multiply,block_eq k (fun i _ => (conv_bound h p i).trans_lt fits) (by omega)]
  simp only [zword,sum_range_one,zero_add,pow_zero,mul_one,conv]
  apply sum_congr rfl
  intro j hj
  rw [padded,if_pos (by have := mem_range.mp hj; omega)]

end SphericalDesigns.VerifiedDot
