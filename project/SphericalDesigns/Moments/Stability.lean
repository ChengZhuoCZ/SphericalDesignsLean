import SphericalDesigns.Moments.Recurrence

/-! Stability of the adjacent and cubic recurrences and of the
derivative-component boundary correction. -/
namespace SphericalDesigns.Construction.Moments
open Bessel Real
noncomputable section
set_option maxHeartbeats 1700000

variable {i j k : ℕ} {b : ℝ} {z : ℕ → ℝ} {A C H : Bessel.Matrix} {x y u v : ℝ}

lemma Model.neighbor (h : Model b z A C H) (hi : i ≤ 2160) :
    |C i 0-I 2 i (i+1) b| ≤ 1/10^52 := by
  have t := mul_le_mul (show |(i:ℝ)+1| ≤ 2161 by
    rw [abs_of_nonneg (by positivity)]; exact_mod_cast (by omega : i+1 ≤ 2161))
    (h.down_one hi) (abs_nonneg _) (by norm_num)
  have r := mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) h.size 2)
    (h.pair (i:=i) (k:=i) (by omega) (by omega)) (abs_nonneg _) (by norm_num)
  rw [←abs_mul] at t
  rw [←abs_pow,←abs_mul] at r
  unfold trueJ at r
  rw [h.adj i hi,I_two]
  rw [abs_le] at t r ⊢
  constructor <;> linarith only [t.1,t.2,r.1,r.2]

theorem Model.two (h : Model b z A C H) (u : col i j ≤ 2160) :
    |C i j-I 2 i (col i j+1) b| ≤ 1/10^48 := by
  unfold col at u
  refine (steps (fun l => C i l-I 2 i (col i l+1) b) (by omega : j ≤ 2160)
    (x:=1/10^52) (by dsimp only;rw [col_zero]; exact h.neighbor (by omega))
    (by norm_num : (0:ℝ) ≤ 4400/10^55) ?_).trans (by norm_num)
  intro l hl
  have k : col i l+2 ≤ 2160 := by unfold col;omega
  have e := mul_le_mul (coeff_bound (k:=col i l) (by omega) (by norm_num)
    (by norm_num : (5:ℝ) ≤ 5)) (h.one (i:=i) (j:=l+1) (by rwa [col_succ]))
    (abs_nonneg _) (by norm_num)
  rw [←abs_mul,col_succ] at e
  apply alternate
  dsimp only
  rw [col_succ,show col i l+2+1 = col i l+1+2 by omega,I_step 1 i (col i l+1) b]
  push_cast
  rw [abs_le] at e ⊢
  constructor <;> linarith only [e.1,e.2,h.mid i l k]

lemma Model.down_three (h : Model b z A C H) (hi : i ≤ 2160) :
    |H i 0-I 3 i i b| ≤ 1/10^48 := by
  refine (backwards (fun l => H l 0-I 3 l l b) hi (x:=1/10^88) ?_
    (by norm_num : (0:ℝ) ≤ 2/10^52) ?_).trans (by norm_num)
  · dsimp only; rw [h.third,zero_sub,abs_neg]
    exact diagonal_seed 3 (by decide) h.lo h.hi
  intro l hl
  apply move
  dsimp only
  have e := h.neighbor (i:=l) (by omega)
  have p := mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) h.size 3)
    (h.pair (i:=l) (k:=l+1) (by omega) (by omega)) (abs_nonneg _) (by norm_num)
  rw [←abs_pow,←abs_mul] at p
  rw [h.descend l hl,I_three l]
  unfold trueJ at p
  rw [abs_le] at e p ⊢
  constructor <;> linarith only [e.1,e.2,p.1,p.2]

theorem Model.three (h : Model b z A C H) (u : col i j ≤ 2160) :
    |H i j-I 3 i (col i j) b| ≤ 1/10^41 := by
  unfold col at u
  refine (steps (fun l => H i l-I 3 i (col i l) b) (by omega : j ≤ 2160)
    (x:=1/10^48) (by dsimp only;rw [col_zero]; exact h.down_three (by omega))
    (by norm_num : (0:ℝ) ≤ 4400/10^48) ?_).trans (by norm_num)
  intro l hl
  have k : col i l+2 ≤ 2160 := by unfold col;omega
  have e := mul_le_mul (coeff_bound (k:=col i l) (by omega) (by norm_num)
    (by norm_num : (3:ℝ) ≤ 5)) (h.two (i:=i) (j:=l) (by omega)) (abs_nonneg _) (by norm_num)
  rw [←abs_mul] at e
  apply alternate
  dsimp only
  rw [col_succ,I_step 2 i (col i l) b]
  rw [abs_le] at e ⊢
  constructor <;> linarith only [e.1,e.2,h.high i l k]

lemma eigen_bound (u : i ≤ 2160) : 0 ≤ eigen i ∧ eigen i ≤ 5000000 := by
  have t : (i:ℝ) ≤ 2160 := by exact_mod_cast u
  unfold eigen
  exact ⟨by positivity, (mul_le_mul t (add_le_add t le_rfl)
    (by positivity) (by norm_num)).trans (by norm_num)⟩

def derivative (b : ℝ) (z : ℕ → ℝ) (A H : Bessel.Matrix) (i j : ℕ) :=
  H i j-(eigen i+eigen (col i j))/2*A i j+last i (col i j) b z

theorem Model.deriv (h : Model b z A C H) (u : col i j ≤ 2160) :
    |derivative b z A H i j-U i (col i j) b| ≤ 2/10^41 := by
  have hi : i ≤ 2160 := by unfold col at u;omega
  have e := h.three u
  have t := h.last_error hi u
  have p : |(eigen i+eigen (col i j))/2| ≤ 5000000 := by
    obtain ⟨a,c⟩ := eigen_bound hi
    obtain ⟨d,f⟩ := eigen_bound u
    rw [abs_le];constructor <;> linarith only [a,c,d,f]
  have r := mul_le_mul p (h.one u) (abs_nonneg _) (by norm_num)
  rw [←abs_mul] at r
  rw [derivative,last_exact]
  rw [abs_le] at e t r ⊢
  constructor <;> linarith only [e.1,e.2,t.1,t.2,r.1,r.2]

end
end SphericalDesigns.Construction.Moments
