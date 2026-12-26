import SphericalDesigns.Bessel.Weighted
import SphericalDesigns.Bessel.Ledger
import Mathlib.Analysis.Complex.ExponentialBounds

/-! Certified tail bounds over both full arcs. This proof permits all
fifteen derivative shifts without using a series convergence theorem. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier Transition Low
noncomputable section
set_option maxHeartbeats 1000000

def ceiling (i : Fin 4) : ℕ := if i.val < 3 then 1944 else 2280

lemma rate_bound (i : Fin 4) : rate * (τ (g2 i):ℝ) ≤ (ceiling i:ℝ) := by
  have d : (inflation * (56/45) * τ (g2 i) : ℚ) ≤ (ceiling i : ℚ) := by fin_cases i <;> decide +kernel
  have v := Rat.cast_le (K:=ℝ) |>.mpr d
  push_cast at v
  exact v

lemma exponential (n : ℕ) : exp (n:ℝ) ≤ (2719/1000:ℝ)^n := by
  rw [←mul_one (n:ℝ),exp_nat_mul]
  exact pow_le_pow_left₀ (exp_pos _).le ((Real.exp_one_lt_d9).le.trans (by norm_num)) _

private theorem integer_check (i : Fin 4) :
    (2719/1000:ℚ)^ceiling i ≤ 1/10^102 * (81/25:ℚ)^(degree i+1-15) := by
  unfold ceiling degree
  split <;> decide +kernel

lemma uniform_tail (i : Fin 4) {x : ℝ} (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) :
    tail (degree i+1-15) x ≤ 1/10^102 := by
  refine (exp_tail _ lo).trans ((div_le_iff₀ (wt_pos _)).mpr ?_)
  refine (exp_le_exp.mpr ((mul_le_mul_of_nonneg_left hi rate_pos.le).trans
    (rate_bound i))).trans ((exponential _).trans ?_)
  unfold wt
  have q := (Rat.cast_le (K:=ℝ)).mpr (integer_check i)
  push_cast at q
  exact q

theorem test_bound (i : Fin 4) (m : ℕ) {p : ℕ} (hp : p ≤ 15) {x : ℝ} (lo : 0 ≤ x)
    (hi : x ≤ (τ (g2 i):ℝ)) :
    err (degree i+1) (test m p x) ≤ 1/10^102 := by
  have dp : p ≤ degree i+1 := by unfold degree;split <;> omega
  have b := higher_bound (degree i+1-p) m p x
  rw [Nat.sub_add_cancel dp] at b
  exact b.trans ((tail_mono (Nat.sub_le_sub_left hp _) _).trans (uniform_tail i lo hi))

lemma even_rem (n m p : ℕ) (x z : ℝ) :
    rem n (test m p x) (-z)^2 = rem n (test m p x) z ^ 2 := by
  let f := test m p x
  have e (j : ℕ) : dim j * coef f j * P j (-z) = sign m * (dim j * coef f j * P j z) := by
    by_cases h : sineParity j = sineParity m
    · rw [parity_P,show sign j = sign m by simp only [sign,h]]
      ring
    · simp [f,zero_parity (parity_test _ _ _) h]
  have u : cut n f (-z) = sign m * cut n f z := by
    rw [cut,series,series,mul_sum]
    exact sum_congr rfl fun j _ => e j
  change (test m p x (-z) - cut n f (-z))^2 = _
  rw [parity_test,u,← mul_sub,mul_pow,sign_sq,one_mul]
  rfl

lemma dual_norm {f : ℝ → ℝ} {L n : ℕ} {row : Fin 26} (g : Counts.Grid L n row)
    (A : ℕ → ℝ) (c : Continuous f) (h : ∀ z, f (-z)^2 = f z^2) :
    moment (gap L n) L A f ^ 2 ≤ size L n A * (prod f f / 2) := by
  have e := bound (show 0 < L by have := g.large; omega) (gap_pos g) (gap_width g) A c h
  simp only [sq] at e ⊢
  refine e.trans ?_
  have z : budget (gap L n) L A ≤ π/B * budget (gap L n) L A := by
    refine le_mul_of_one_le_left (budget_pos (gap_pos g) L A) ((one_le_div B_pos).mpr ?_)
    norm_num [B,inflation]
    linarith only [pi_gt_three]
  exact (mul_le_mul_of_nonneg_right z (prod_pos f)).trans_eq (by unfold size; ring)

lemma truncation {L n : ℕ} {row : Fin 26} (g : Counts.Grid L n row) (i : Fin 4)
    (A : ℕ → ℝ) (m : ℕ) {p : ℕ} (hp : p ≤ 15) {x : ℝ} (lo : 0 ≤ x)
    (hi : x ≤ (τ (g2 i):ℝ)) :
    |moment (gap L n) L A (rem (degree i+1) (test m p x))| ≤ 1/10^51 * √(size L n A) := by
  have c := size_pos g A
  have d := dual_norm g A (rem_cont (degree i+1) (test_cont m p x)) (even_rem _ _ _ _)
  have t := mul_le_mul_of_nonneg_left (test_bound i m hp lo hi) c
  apply le_of_sq_le_sq _ (by positivity)
  rw [sq_abs,mul_pow,sq_sqrt c]
  exact (d.trans t).trans_eq (by ring)

end
end SphericalDesigns.Construction.Bessel
