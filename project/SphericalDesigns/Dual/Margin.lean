import SphericalDesigns.TransitionBudget

/-! A two-pole estimate for the motion radius. Each pole uses a
separate real component at the corresponding order. We keep the
ordinary frame energy and the total reserve in the same inequality
until after adding the Taylor remainder of the motion. -/
namespace SphericalDesigns.Construction.Dual
open Real Finset Transition
noncomputable section
set_option maxHeartbeats 1500000

lemma limit_pos (d : Fin 6) : 0 ≤ (dualLimits d:ℝ) :=
  Rat.cast_nonneg.mpr (by fin_cases d <;> decide +kernel)

lemma sum_root {x y r : ℝ} (a : 0 ≤ x) (b : 0 ≤ y) (c : x+y ≤ r) :
    √x + √y ≤ √2 * √r := by
  apply le_of_sq_le_sq _ (by positivity)
  rw [add_sq,mul_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 2),sq_sqrt a,sq_sqrt b,sq_sqrt ((add_nonneg a b).trans c)]
  have q := sq_nonneg (√x - √y)
  rw [sub_sq,sq_sqrt a,sq_sqrt b] at q
  linarith only [c,q]

theorem two_poles {R : ℝ} (r : Fin 6 → ℝ) (p : ∀ d, 0 ≤ r d) (h : ∑ d, r d ≤ R) :
    ∑ d, (dualLimits d:ℝ) * (√2 * √(r d)) ≤ 49/1000 * √R := by
  have a : ∑ d, (dualLimits d:ℝ)^2 ≤ (3398/100000:ℝ)^2 := by
    have c := six_column_bound (fun d => (dualLimits d:ℝ))
      (fun d => le_of_eq (abs_of_nonneg (limit_pos d)))
    have q := (sq_le_sq₀ (sqrt_nonneg _) (by norm_num)).mpr c.le
    rwa [sq_sqrt (sum_nonneg fun _ _ => sq_nonneg _)] at q
  have b : ∑ d, (√2 * √(r d))^2 ≤ 2 * R := by
    simp only [mul_pow,sq_sqrt (show (0:ℝ) ≤ 2 by norm_num),sq_sqrt (p _),←mul_sum]
    exact mul_le_mul_of_nonneg_left h (by norm_num)
  have rp : 0 ≤ R := (sum_nonneg fun d _ => p d).trans h
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,sq_sqrt rp]
  refine (sum_mul_sq_le_sq_mul_sq univ (fun d => (dualLimits d:ℝ))
    (fun d => √2 * √(r d))).trans ((mul_le_mul a b (sum_nonneg fun _ _ => sq_nonneg _)
      (sq_nonneg _)).trans ?_)
  linarith only [rp]

lemma move_budget :
    (12/10000:ℝ) + 1/10^12 + √3/8*(85/1000)^2 ≤ 28/10000 := by
  have a : √3 ≤ 174/100 := (sqrt_le_iff.mpr ⟨by norm_num,by norm_num⟩)
  linarith only [a]

/-- The margin includes both the factor √2 for the two poles and
a budget of 0.0012 for the unreserved initial aliases. -/
theorem combined_radius {R N E : ℝ} (p : 0 ≤ R) (q : 0 ≤ N)
    (f : 17/10000*N^2 + R ≤ E) :
    49/1000*√R + (12/10000 + 1/10^12 + √3/8*(85/1000)^2)*N ≤ 84/1000*√E := by
  refine (add_le_add le_rfl (mul_le_mul_of_nonneg_right move_budget q)).trans ?_
  have nn : 0 ≤ E := (add_nonneg (by positivity) p).trans f
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,sq_sqrt nn]
  have r := sq_nonneg (67/1000*√R - 20/10000*N)
  rw [sub_sq,mul_pow,sq_sqrt p,mul_pow] at r
  rw [add_sq,mul_pow,sq_sqrt p,mul_pow]
  linarith only [f,r,p,sq_nonneg N]

end
end SphericalDesigns.Construction.Dual

