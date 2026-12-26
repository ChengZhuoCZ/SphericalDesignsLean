import SphericalDesigns.Dual.Target

/-! A finite certificate for the six reserved functionals. The integer
residual compares the product of the actual triangular factor and an
integer witness with the same jet table as the Gram computation. -/
namespace SphericalDesigns.Construction.Dual
open Finset Moments SphericalDesigns.VerifiedDot Bessel
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1800

def check (L : Triangle.Columns) (d : Fin 6) (e : Bool) (p Y b : ℕ) : Bool :=
  decide (normBlock Y L.length ≤ ((b:ℤ)*10^12)^2) &&
  small 768 (sizeN d) 277 (rawVec d e p - 10^57 * step (sizeN d) Y L 0)

abbrev Costs := Bool → ℕ → ℕ

def Proof (L : Triangle.Columns) (d : Fin 6) (b : Costs) :=
  L.length ≤ 1200 ∧ ∀ e (p : Fin 10), ∃ Y, check L d e p.val Y (b e p.val) = true

def indices (d : Fin 6) := active (slot d) (degree 1)
def realY (Y q : ℕ) := (digitY Y q:ℝ)/10^24
def applyK (L : Triangle.Columns) (d : Fin 6) (Y i : ℕ) :=
  ∑ q ∈ range L.length, realY Y q * Triangle.K L (slot d) i q

variable {d : Fin 6} {e : Bool} {i p Y b : ℕ} {L : Triangle.Columns}

lemma test_result (h : L.length ≤ 1200) (hp : p ≤ 9)
    (ok : check L d e p Y b = true) (u : ℕ) (hu : u < sizeN d) :
    |raw d e p (col (slot d) u) - 10^57 * action L Y u| ≤ 2^277 := by
  have a := (Bool.and_eq_true_iff.mp ok).2
  rw [raw_eq,step_eq,zsmul,zsub] at a
  refine small_spec (by decide) (fun j _ => ?_) a hu
  exact (add_le_add (subb (raw_bound d e hp (col (slot d) j))
    (times (by norm_num : |(10:ℤ)^57| ≤ 10^57) (action_bound h Y j))) le_rfl).trans_lt
    (by norm_num)

theorem norm_estimate (ok : check L d e p Y b = true) :
    ∑ q ∈ range L.length, (realY Y q)^2 ≤ ((b:ℝ)/10^12)^2 := by
  have a := of_decide_eq_true (Bool.and_eq_true_iff.mp ok).1
  rw [normBlock,Gram.accum_eq] at a
  have c := (Int.cast_le (R:=ℝ)).mpr a
  push_cast at c
  simp only [realY,div_pow,←sum_div]
  linarith only [c]

lemma applyK_eq (L : Triangle.Columns) (d : Fin 6) (Y i : ℕ) :
    applyK L d Y i = (action L Y ((i-slot d)/2):ℝ) / 10^48 := by
  simp only [applyK,realY,Triangle.K,action,Int.cast_sum,Int.cast_mul,sum_div]
  exact sum_congr rfl fun q _ => by ring

theorem residual_bound (h : L.length ≤ 1200) (hp : p ≤ 9)
    (ok : check L d e p Y b = true) (hi : i ∈ indices d) :
    |target d e p i - applyK L d Y i| ≤ 1/10^20 := by
  have a := Triangle.inside.mp hi
  have ci : col (slot d) ((i-slot d)/2) = i := by unfold col;omega
  have r := test_result h hp ok ((i-slot d)/2)
    ((Triangle.col_le (a.2.2.trans a.1)).mpr (ci.symm ▸ a.1 : col (slot d) ((i-slot d)/2) ≤ degree 1))
  rw [ci] at r
  have c := (Int.cast_le (R:=ℝ)).mpr r
  push_cast at c
  rw [abs_le] at c
  have bnd := raw_approx d e hp (a.1.trans (Triangle.degree_bound 1))
  rw [abs_le] at bnd
  rw [applyK_eq,abs_le]
  constructor <;> linarith only [c,bnd]

end
end SphericalDesigns.Construction.Dual

