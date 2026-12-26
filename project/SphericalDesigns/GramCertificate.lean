import Mathlib.Tactic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
open scoped BigOperators
namespace SphericalDesigns
namespace GramCertificate
variable {ι κ : Type*} [Fintype ι] [Fintype κ]
noncomputable section

def form (M : ι → ι → ℝ) (x : ι → ℝ) : ℝ := ∑ i, ∑ j, M i j * x i * x j

def gram (A : ι → κ → ℝ) (i j : ι) : ℝ := ∑ k, A i k * A j k

lemma gram_symm (A : ι → κ → ℝ) (i j : ι) : gram A i j = gram A j i := by
  unfold gram
  exact Finset.sum_congr rfl (fun k _ => mul_comm _ _)

theorem form_gram (A : ι → κ → ℝ) (x : ι → ℝ) :
    form (gram A) x = ∑ k, (∑ i, A i k * x i)^2 := by
  classical
  unfold form gram
  simp_rw [Finset.sum_mul]
  calc
    _ = ∑ i, ∑ k, ∑ j, A i k * A j k * x i * x j :=
      Finset.sum_congr rfl (fun i _ => Finset.sum_comm)
    _ = ∑ k, ∑ i, ∑ j, A i k * A j k * x i * x j := Finset.sum_comm
    _ = _ := ?_
  apply Finset.sum_congr rfl
  intro k _
  rw [sq, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- Symmetric absolute row-sum majorization, independent of floating point.
Proof uses both copies of the symmetric row bound, not a scalar entry bound. -/
theorem form_row_lower (M : ι → ι → ℝ) (r : ℝ)
    (symm : ∀ i j, M i j = M j i)
    (row : ∀ i, (∑ j, |M i j|) ≤ r) (x : ι → ℝ) :
    -(r * ∑ i, (x i)^2) ≤ form M x := by
  classical
  have pair (i j : ι) :
      -(|M i j| *(x i)^2 + |M i j| *(x j)^2) ≤ 2 * (M i j * x i * x j) := by
    rcases le_or_gt 0 (M i j) with h|h
    · rw [abs_of_nonneg h]
      nlinarith only [mul_nonneg h (sq_nonneg (x i + x j))]
    · rw [abs_of_neg h]
      nlinarith only [mul_nonneg (neg_nonneg.mpr h.le) (sq_nonneg (x i-x j))]
  have diag : (∑ i, ∑ j, |M i j| *(x i)^2) ≤ r * ∑ i, (x i)^2 := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [← Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right (row i) (sq_nonneg _)
  have diag' : (∑ i, ∑ j, |M i j| *(x j)^2) = ∑ i, ∑ j, |M i j| *(x i)^2 := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl (fun j _ => Finset.sum_congr rfl (fun i _ => by rw [symm i j]))
  have g := Finset.sum_le_sum (s:=Finset.univ) (fun i _ =>
    Finset.sum_le_sum (s:=Finset.univ) (fun j _ => pair i j))
  simp only [Finset.sum_neg_distrib, Finset.sum_add_distrib, ← Finset.mul_sum] at g
  rw [diag'] at g
  unfold form
  linarith only [diag, g]

/-- Integer Cholesky *witness* implication used in Appendix A. The witness need
not have resulted from a correct floating-point algorithm. This lower Gram
bound follows over the reals as soon as the exact row bounds are checked. -/
theorem lower_of_residual {τ : Type*} [Fintype τ] [DecidableEq ι]
    (A : ι → κ → ℝ) (B : ι → τ → ℝ) (c r : ℝ)
    (row : ∀ i, (∑ j, |gram A i j - gram B i j - (if i=j then c else 0)|) ≤ r)
    (x : ι → ℝ) : (c-r)*(∑ i, (x i)^2) ≤ ∑ k, (∑ i, A i k * x i)^2 := by
  let M := fun i j => gram A i j - gram B i j - (if i=j then c else 0)
  have hsymm i j : M i j = M j i := by
    dsimp [M]
    rw [gram_symm A i j,gram_symm B i j]
    by_cases hij : i=j <;> simp [hij, Ne.symm]
  have h := form_row_lower M r hsymm row x
  have hd : form M x = form (gram A) x - form (gram B) x - c*(∑ i, (x i)^2) := by
    unfold form M
    simp only [sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    simp [sq, mul_assoc]
  rw [hd,form_gram,form_gram] at h
  have hp : 0 ≤ ∑ k, (∑ i, B i k*x i)^2 := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  linarith only [h,hp]

/-- Explicit Appendix A margin past the interval-to-integer discretization. -/
theorem appendixA_singular_margin : (0.12:ℝ) < 1/8 - Real.sqrt (5000*11000)/2^21 := by
  have hs : Real.sqrt (5000*11000:ℝ) < 7500 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  calc
    _ < 1/8 - (7500:ℝ)/2^21 := by norm_num
    _ < _ := sub_lt_sub_left (div_lt_div_of_pos_right hs (by positivity)) _

end
end GramCertificate
end SphericalDesigns
