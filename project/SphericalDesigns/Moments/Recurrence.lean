import SphericalDesigns.Moments.Bounds

/-! A stability argument independent of the integer representation of
the three arrays. The second array includes the final adjacent entry. -/
namespace SphericalDesigns.Construction.Moments
open Bessel Real
noncomputable section
set_option maxHeartbeats 1700000

def col (i j : ℕ) := i + 2*j

structure Model (b : ℝ) (z : ℕ → ℝ) (A C H : Bessel.Matrix) : Prop extends Input b z where
  first : A 2160 0 = 0
  third : H 2160 0 = 0
  diag : ∀ i < 2160, |(eigen i-eigen (i+1))*
      (A i 0-A (i+1) 0-b*z i*z (i+1)) - cross i (i+1) b z| ≤ 1/10^60
  horiz : ∀ i j, col i j+2 ≤ 2160 → let k := col i j
    |(eigen i-eigen (k+1))*(A i (j+1)+A i j) -
      (2*(k:ℝ)+3)*cross i (k+1) b z| ≤ 1/10^60
  adj : ∀ i ≤ 2160, C i 0 = ((i:ℝ)+1)*A i 0 - b^2*z i^2/2
  mid : ∀ i j, col i j+2 ≤ 2160 →
    C i (j+1)+C i j = (2*(col i j:ℝ)+5)*A i (j+1)
  descend : ∀ i < 2160, H i 0 = H (i+1) 0+b^3*z i*z (i+1)-C i 0
  high : ∀ i j, col i j+2 ≤ 2160 →
    H i (j+1)+H i j = (2*(col i j:ℝ)+3)*C i j

variable {i j k : ℕ} {b : ℝ} {z : ℕ → ℝ} {A C H : Bessel.Matrix} {x y u v : ℝ}

lemma col_zero (i : ℕ) : col i 0 = i := by simp [col]
lemma col_succ (i j : ℕ) : col i (j+1) = col i j + 2 := by unfold col;omega

lemma steps (f : ℕ → ℝ) (hj : j ≤ 2160) (start : |f 0| ≤ x) (p : 0 ≤ y)
    (inc : ∀ l < j, |f (l+1)| ≤ |f l| + y) : |f j| ≤ x + 2160*y := by
  suffices |f j| ≤ x + (j:ℝ)*y from this.trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_right (by exact_mod_cast hj) p))
  clear hj
  induction j with
  | zero => simpa using start
  | succ j ih =>
    apply (inc j (by omega)).trans
    have h := ih (fun l hl => inc l (by omega))
    push_cast
    linarith only [h]

lemma backwards (f : ℕ → ℝ) (hi : i ≤ 2160) (start : |f 2160| ≤ x) (p : 0 ≤ y)
    (inc : ∀ l < 2160, |f l| ≤ |f (l+1)| + y) : |f i| ≤ x + 2160*y := by
  have h := steps (fun j => f (2160-j)) (by omega : 2160-i ≤ 2160) start p (by
    intro l hl
    have e := inc (2160-(l+1)) (by omega)
    rwa [show 2160-(l+1)+1 = 2160-l by omega] at e)
  dsimp only at h
  rwa [show 2160-(2160-i)=i by omega] at h

lemma move (h : |x-y| ≤ u) : |x| ≤ |y|+u :=
  by linarith only [(abs_sub_abs_le_abs_sub x y).trans h]

lemma alternate (h : |x+y| ≤ u) : |x| ≤ |y|+u := by
  simpa using (move (y:=-y) (by simpa using h) : |x| ≤ |-y|+u)

lemma Input.from_cross (h : Input b z) (lt : i < k) (hk : k ≤ 2160) (vy : |y| ≤ 4400)
    (e : |(eigen i-eigen k)*x - y*cross i k b z| ≤ 1/10^60) :
    |x-y*I 0 i k b| ≤ 2/10^60 := by
  have t := mul_le_mul vy (h.cross_error (i:=i) (by omega) hk) (abs_nonneg _) (by norm_num)
  rw [←abs_mul,mul_sub,cross_exact _ lt.ne] at t
  have a := abs_sub_le ((eigen i-eigen k)*x) (y*cross i k b z)
    (y*((eigen i-eigen k)*I 0 i k b))
  refine (le_mul_of_one_le_left (abs_nonneg _) (gap lt)).trans ?_
  rw [←abs_mul,mul_sub,mul_left_comm (eigen i-eigen k) y]
  linarith only [a,e,t]

lemma Model.down_one (h : Model b z A C H) (hi : i ≤ 2160) :
    |A i 0 - I 1 i i b| ≤ 1/10^56 := by
  refine (backwards (fun l => A l 0-I 1 l l b) hi (x:=1/10^88) ?_
    (by norm_num : (0:ℝ) ≤ 3/10^60) ?_).trans (by norm_num)
  · dsimp only; rw [h.first,zero_sub,abs_neg]
    exact diagonal_seed 3 (by decide) h.lo h.hi
  intro l hl
  apply move
  have e := h.from_cross (i:=l) (k:=l+1) (by omega) (by omega)
    (by norm_num : |(1:ℝ)| ≤ 4400) (by simpa using h.diag l hl)
  have p := mul_le_mul h.size (h.pair (i:=l) (k:=l+1) (by omega) (by omega))
    (abs_nonneg _) (by norm_num)
  rw [←abs_mul] at p
  dsimp only
  rw [I_one l]
  unfold trueJ at p
  rw [abs_le] at e p ⊢
  constructor <;> linarith only [e.1,e.2,p.1,p.2]

lemma coeff_bound (le : k ≤ 2160) (v : 0 ≤ x) (w : x ≤ 5) : |2*(k:ℝ)+x| ≤ 4400 := by
  have h : (k:ℝ) ≤ 2160 := by exact_mod_cast le
  rw [abs_of_nonneg (by positivity)]
  linarith only [h,w]

theorem Model.one (h : Model b z A C H) (u : col i j ≤ 2160) :
    |A i j-I 1 i (col i j) b| ≤ 1/10^55 := by
  unfold col at u
  refine (steps (fun l => A i l-I 1 i (col i l) b) (by omega : j ≤ 2160)
    (x:=1/10^56) (by dsimp only; rw [col_zero]; exact h.down_one (by omega))
    (by norm_num : (0:ℝ) ≤ 2/10^60) ?_).trans (by norm_num)
  intro l hl
  have k : col i l+2 ≤ 2160 := by unfold col;omega
  have e := h.from_cross (i:=i) (k:=col i l+1) (by unfold col;omega) (by omega)
    (coeff_bound (by omega) (by norm_num) (by norm_num : (3:ℝ) ≤ 5)) (h.horiz i l k)
  apply alternate
  dsimp only
  rw [col_succ,I_step 0 i (col i l) b]
  convert e using 2
  ring

end
end SphericalDesigns.Construction.Moments
