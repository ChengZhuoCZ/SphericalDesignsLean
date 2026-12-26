import SphericalDesigns.Dense.Cover
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic

/-! Pass from the per-entry integer assertions to a positive lower bound
on the actual real quadratic form, with room for the input errors. -/
namespace SphericalDesigns.Dense
open Finset
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192

abbrev Vec := ℕ → ℝ
abbrev Kernel := ℕ → ℕ → ℝ
def dot (d : ℕ) (x y : Vec) := ∑ i ∈ range d, x i*y i
def size (d : ℕ) (x : Vec) := ∑ i ∈ range d, |x i|
def quad (d : ℕ) (x : Vec) (A : Kernel) :=
  ∑ u ∈ range d, ∑ i ∈ range d, A u i*x u*x i

variable {d : ℕ} (x : Vec)

lemma size_nn : 0 ≤ size d x := sum_nonneg fun _ _ => abs_nonneg _

lemma quad_add (A B : Kernel) :
    quad d x (fun u i => A u i+B u i) = quad d x A + quad d x B := by
  simp only [quad,add_mul,sum_add_distrib]

lemma quad_sub (A B : Kernel) :
    quad d x (fun u i => A u i-B u i) = quad d x A - quad d x B := by
  simp only [quad,sub_mul,sum_sub_distrib]

lemma quad_smul (a : ℝ) (A : Kernel) :
    quad d x (fun u i => a * A u i) = a*quad d x A := by
  simp only [quad,mul_sum,mul_assoc]

lemma quad_outer (y : Vec) :
    quad d x (fun u i => y u*y i) = dot d x y ^ 2 := by
  rw [quad,dot,sq,sum_mul]
  apply sum_congr rfl; intro u _
  rw [mul_sum]
  apply sum_congr rfl;intro i _;ring

lemma quad_diag (a : ℝ) :
    quad d x (fun u i => if i=u then a else 0) = a * ∑ i ∈ range d, x i^2 := by
  rw [quad,mul_sum]
  apply sum_congr rfl; intro u h
  rw [sum_eq_single_of_mem u h,if_pos rfl,mul_assoc,sq]
  intro i _ m;rw [if_neg m,zero_mul,zero_mul]

lemma quad_small {A : Kernel} {B : ℝ} (h : ∀ u < d, ∀ i < d, |A u i| ≤ B) :
    |quad d x A| ≤ B * size d x ^ 2 := by
  rw [quad,size,sq,sum_mul,mul_sum]
  apply (abs_sum_le_sum_abs ..).trans
  apply sum_le_sum;intro u a
  rw [←mul_assoc,mul_sum]
  apply (abs_sum_le_sum_abs ..).trans
  apply sum_le_sum;intro i b
  rw [abs_mul,abs_mul]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (h u (mem_range.mp a) i (mem_range.mp b)) (abs_nonneg _)) (abs_nonneg _)

lemma gram_nn (s : List Column) :
    0 ≤ quad d x (fun u i => (gram s u i:ℝ)) := by
  induction s with
  | nil => simp [quad,gram]
  | cons y s ih =>
    have e : (fun u i => (gram (y::s) u i:ℝ)) =
        fun u i => (y u:ℝ)*(y i:ℝ)+(gram s u i:ℝ) := by
      funext u i;simp [gram]
    rw [e,quad_add,quad_outer x (fun i => (y i:ℝ))]
    exact add_nonneg (sq_nonneg _) ih

lemma size_bound (h : d ≤ 512) :
    size d x ^ 2 ≤ 512 * ∑ i ∈ range d, x i ^ 2 := by
  have a := sq_sum_le_card_mul_sum_sq (s:=range d) (f:=fun i => |x i|)
  simp only [sq_abs,card_range] at a
  exact a.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast h) (by positivity))

theorem lower {D : Data} (v : Shape D) {l h : ℕ} {bs : List Batch}
    (e : ∀ u < dim D, ∀ i < dim D, |err D l h bs u i| ≤ 2^155) :
    (1/40:ℝ)*size (dim D) x ^ 2 ≤
      quad (dim D) x (fun u i => (mat D l h u i:ℝ)) / 2^164 := by
  have y : |quad (dim D) x (fun u i => (err D l h bs u i:ℝ))| ≤
        2^155 * size (dim D) x ^ 2 := by
    apply quad_small;intro u a i b
    exact_mod_cast e u a i b
  have f : (fun u i => (err D l h bs u i:ℝ)) =
      fun u i => (mat D l h u i:ℝ) - 1048576*(gram (columns bs) u i:ℝ) -
        (if i=u then (2:ℝ)^168 else 0) := by
    funext u i
    rw [err];split <;> push_cast <;> ring
  rw [f,quad_sub,quad_sub,quad_smul,quad_diag] at y
  rw [le_div_iff₀ (by norm_num : (0:ℝ)<2^164)]
  linarith only [(abs_le.mp y).1,gram_nn (d:=dim D) x (columns bs),
    size_bound x v.width.2,sq_nonneg (size (dim D) x)]

end
end SphericalDesigns.Dense
