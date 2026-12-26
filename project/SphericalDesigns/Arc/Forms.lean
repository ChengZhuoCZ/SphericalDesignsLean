import SphericalDesigns.Arc.Signed

/-! Matrix of the signed Taylor comparison. Every coefficient, including
the nominal signed coefficient, is taken before squaring the column. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel
noncomputable section
set_option maxHeartbeats 1300000

def dot (S : Finset ℕ) (a x : ℕ → ℝ) := ∑ j ∈ S, a j*x j
def outer (u : ℕ → ℝ) (i j : ℕ) := u i * u j

lemma outer_eq (S : Finset ℕ) (a x : ℕ → ℝ) :
    form S a (outer x) = dot S a x ^ 2 := by
  simp only [form,outer,dot,sq,sum_mul,mul_sum]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

lemma linear (S : Finset ℕ) (a : ℕ → ℝ) (M : Bessel.Matrix) (w : ℝ) :
    form S a (fun i j => w * M i j) = w * form S a M := by
  simp only [form,mul_sum]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

lemma diff (S : Finset ℕ) (a : ℕ → ℝ) (M N : Bessel.Matrix) :
    form S a (fun i j => M i j - N i j) = form S a M - form S a N := by
  simp only [form,mul_sub,sum_sub_distrib]

lemma plus (S : Finset ℕ) (a : ℕ → ℝ) (M N : Bessel.Matrix) :
    form S a (fun i j => M i j + N i j) = form S a M + form S a N := by
  simp only [form,mul_add,sum_add_distrib]

lemma family {ι : Type} (S : Finset ℕ) (a : ℕ → ℝ) (s : Finset ι) (M : ι → Bessel.Matrix) :
    form S a (fun i j => ∑ k ∈ s, M k i j) = ∑ k ∈ s, form S a (M k) := by
  simp only [form,mul_sum]
  conv_rhs => rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_comm

lemma gram_sum {ι : Type} (S : Finset ℕ) (a : ℕ → ℝ) (s : Finset ι)
    (w : ι → ℝ) (u : ι → ℕ → ℝ) :
    form S a (fun i j => ∑ k ∈ s, w k*outer (u k) i j) =
      ∑ k ∈ s, w k*dot S a (u k)^2 := by
  rw [family _ _ _ (fun k i j => w k * outer (u k) i j)]
  apply sum_congr rfl
  intro i _
  rw [linear,outer_eq]

def diag (v : ℝ) (i j : ℕ) := if i = j then v else 0

lemma diag_eq (S : Finset ℕ) (a : ℕ → ℝ) (v : ℝ) :
    form S a (diag v) = v * ∑ j ∈ S, a j^2 := by
  rw [form,mul_sum]
  apply sum_congr rfl
  intro i hi
  rw [sum_eq_single_of_mem i hi]
  · rw [diag,if_pos rfl]
    ring
  · intro j _ ne
    rw [diag,if_neg (Ne.symm ne),mul_zero]

namespace Row

def column (R : Row) (m p j : ℕ) := basis m R.east j p R.box.t
def main (R : Row) (m j : ℕ) := combination (R.box.g R.diff) (fun p => R.column m p j)
def matrix (R : Row) (m i j : ℕ) :=
  R.weight*outer (R.main m) i j - ∑ p ∈ count,R.price p*outer (R.column m p) i j

lemma data_eq (R : Row) (m N : ℕ) (a : ℕ → ℝ) (p : ℕ) :
    dot (active m N) a (R.column m p) = data m N a R.east R.box.t p :=
  (expand ..).symm

lemma main_eq (R : Row) (m N : ℕ) (a : ℕ → ℝ) :
    dot (active m N) a (R.main m) = R.nominal (data m N a R.east R.box.t) := by
  simp only [nominal,combination,main,dot,← data_eq R, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

theorem matrix_eq (R : Row) (m N : ℕ) (a : ℕ → ℝ) :
    form (active m N) a (R.matrix m) = R.value m N a := by
  unfold matrix
  rw [Arc.diff,linear,outer_eq,main_eq,gram_sum _ _ _ R.price (R.column m)]
  simp only [data_eq,value,lower]

end Row

def aggregate {ι : Type} (s : Finset ι) (R : ι → Row) (r : Fin 4) (m i j : ℕ) :=
  (∑ k ∈ s,(R k).matrix m i j) - targetMatrix r m i j

theorem aggregate_eq {ι : Type} (s : Finset ι) (R : ι → Row) (r : Fin 4)
    (m : ℕ) (a : ℕ → ℝ) :
    form (active m (degree r)) a (aggregate s R r m) =
      (∑ k ∈ s,(R k).value m (degree r) a) - target r m a := by
  unfold aggregate
  rw [diff,family _ _ _ (fun k => (R k).matrix m),target_form]
  simp only [Row.matrix_eq]

end
end SphericalDesigns.Construction.Arc
