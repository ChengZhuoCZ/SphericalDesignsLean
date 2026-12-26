import SphericalDesigns.Dense.Scalar

/-! A difference operator on the entire frequency interval 0,...,N.
Its two boundary coefficients vanish. No values beyond the interval
enter the summation by parts. -/
namespace SphericalDesigns.Dense.Difference
open Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def eig (k : ℕ) := (k:ℝ)*(k+1)
def forward (N : ℕ) (f : Vec) (i : ℕ) :=
  ((i:ℝ)+1)*(N-i)*(f i-f (i+1))
def backward (N : ℕ) (f : Vec) (i : ℕ) :=
  (i:ℝ)*(N-i+1)*(f i-f (i-1))
def lap (N : ℕ) (f : Vec) (i : ℕ) := forward N f i + backward N f i
def shift (N k : ℕ) (f : Vec) (i : ℕ) := lap N f i - eig k * f i

variable {N k i : ℕ} (x y : Vec)

lemma dot_comm (d : ℕ) : dot d x y = dot d y x :=
  sum_congr rfl fun _ _ => mul_comm ..

lemma summation (N : ℕ) :
    dot (N+1) x (lap N y) =
      ∑ i ∈ range N, ((i:ℝ)+1)*(N-i)*(x i-x (i+1))*(y i-y (i+1)) := by
  simp only [dot,lap,mul_add,sum_add_distrib]
  rw [sum_range_succ,sum_range_succ' (fun i => x i * backward N y i)]
  simp only [forward,backward,sub_self,mul_zero,zero_mul,Nat.cast_zero,Nat.cast_add,
    Nat.cast_one,Nat.add_sub_cancel,add_zero,←sum_add_distrib]
  exact sum_congr rfl fun _ _ => by ring

lemma self_adjoint (N : ℕ) : dot (N+1) x (lap N y) = dot (N+1) y (lap N x) := by
  rw [summation,summation]
  exact sum_congr rfl fun _ _ => by ring

lemma shift_dot (N k : ℕ) :
    dot (N+1) x (shift N k y) = dot (N+1) x (lap N y) - eig k * dot (N+1) x y := by
  unfold shift
  rw [dot_sub,dot_scale]

lemma shift_symm (N k : ℕ) :
    dot (N+1) x (shift N k y) = dot (N+1) y (shift N k x) := by
  rw [shift_dot,shift_dot,self_adjoint, dot_comm x y]

/-- Falling factorial polynomials. -/
def fall (k : ℕ) (t : ℝ) := ∏ j ∈ range k, (t-j)
def newton (k : ℕ) (i : ℕ) := fall k i

lemma fall_zero (t : ℝ) : fall 0 t = 1 := by simp [fall]

lemma fall_succ (t : ℝ) (k : ℕ) : fall (k+1) t = (t-k)*fall k t := by
  rw [fall,prod_range_succ,fall,mul_comm]

lemma fall_shift (t : ℝ) (k : ℕ) : fall (k+1) (t+1) = (t+1)*fall k t := by
  rw [fall,prod_range_succ',fall,mul_comm]
  simp only [Nat.cast_zero,sub_zero]
  congr 1;apply prod_congr rfl;intro j _
  push_cast;ring

lemma left_diff (i k : ℕ) :
    (i:ℝ)*(newton (k+1) i-newton (k+1) (i-1)) =
      ((k:ℝ)+1)*newton (k+1) i := by
  cases i with
  | zero =>
    have w : fall (k+1) 0 = 0 := by
      simpa using fall_shift (-1) k
    simp [newton,w]
  | succ i =>
    rw [Nat.succ_sub_one]
    simp only [newton,Nat.cast_succ];rw [fall_shift,fall_succ]
    ring

lemma right_diff (i k : ℕ) :
    newton (k+1) i - newton (k+1) (i+1) = -((k:ℝ)+1)*newton k i := by
  simp only [newton,Nat.cast_add,Nat.cast_one];rw [fall_shift,fall_succ]
  ring

lemma lap_zero (N : ℕ) : lap N (newton 0) = fun _ => 0 := by
  funext i; simp [lap,backward,forward,newton,fall_zero]

lemma triangular (N k : ℕ) : lap N (newton (k+1)) =
    fun i => eig (k+1)*newton (k+1) i - ((k:ℝ)+1)^2*(N-k)*newton k i := by
  funext i
  rw [lap,backward,forward,right_diff,
    show (i:ℝ)*(N-i+1)*(newton (k+1) i - newton (k+1) (i-1)) =
      (N-i+1)*(((k:ℝ)+1)*newton (k+1) i) by rw [←left_diff];ring]
  simp only [newton,fall_succ,eig,Nat.cast_add,Nat.cast_one];ring

lemma triangular_zero (u : i < k) : newton k i = 0 := by
  exact prod_eq_zero (mem_range.mpr u) (by simp)

lemma triangular_pos (i : ℕ) : 0 < newton i i := by
  unfold newton fall;apply prod_pos;intro j h
  exact sub_pos.mpr (by exact_mod_cast mem_range.mp h)

end
end SphericalDesigns.Dense.Difference
