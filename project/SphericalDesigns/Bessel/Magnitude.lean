import SphericalDesigns.Bessel.Fields

/-! Physical and truncated derivative bounds including the product
rule cost for the meridional field. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier Transition Low
noncomputable section
set_option maxHeartbeats 1000000

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}
    {F H : Jets} {M x : ℝ} {p : ℕ}

lemma test_norm (m p : ℕ) (x : ℝ) : prod (test m p x) (test m p x) / 2 ≤ 1 := by
  have h := test_cont m p x
  have u : prod (test m p x) (test m p x) ≤ ∫ _z in (-1:ℝ)..1,(1:ℝ) := by
    apply intervalIntegral.integral_mono_on (by norm_num)
      ((h.mul h).intervalIntegrable ..) (continuous_const.intervalIntegrable ..)
    intro z hz
    have e := (test_abs m p x z).trans (pow_le_one₀ (abs_nonneg z)
      (abs_le.mpr ⟨hz.1,hz.2⟩))
    rw [←sq,←sq_abs]
    exact pow_le_one₀ (abs_nonneg _) e
  norm_num at u
  linarith only [u]

lemma full_bound (g : Counts.Grid L n row) (A : ℕ → ℝ) (m p : ℕ) (x : ℝ) :
    |full L n m A p x| ≤ √(size L n A) := by
  have e (z : ℝ) : test m p x (-z)^2 = test m p x z^2 := by
    rw [parity_test,mul_pow,sign_sq,one_mul]
  have h := dual_norm g A (test_cont ..) e
  rw [full,abs_mul,signProd_norm,one_mul]
  apply le_of_sq_le_sq _ (sqrt_nonneg _)
  rw [sq_abs,sq_sqrt (size_pos g A)]
  exact h.trans (mul_le_of_le_one_right (size_pos g A) (test_norm ..))

def factor (m p : ℕ) (x : ℝ) := ((p:ℝ)+1+B*|x|) / ((m:ℝ)+1)

lemma vertical_bound (m : ℕ) (h : |F p x| ≤ M) (k : |F (p+1) x| ≤ M) :
    |vertical m F p x| ≤ factor m p x * M := by
  rw [vertical,abs_div,abs_of_pos (by positivity : 0 < (m:ℝ)+1),factor,div_mul_eq_mul_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_mul,abs_of_pos B_pos,abs_of_pos (by positivity : 0 < (p:ℝ)+1),
    add_mul ((p:ℝ)+1) (B*|x|)]
  exact add_le_add (mul_le_mul_of_nonneg_left h (by positivity))
    (mul_le_mul_of_nonneg_left k (mul_nonneg B_pos.le (abs_nonneg _)))

lemma vertical_error (m : ℕ) (h : |F p x - H p x| ≤ M)
    (k : |F (p+1) x - H (p+1) x| ≤ M) :
    |vertical m F p x - vertical m H p x| ≤ factor m p x * M := by
  have e : vertical m F p x - vertical m H p x = vertical m (fun i t => F i t - H i t) p x := by
    unfold vertical;ring
  rw [e]
  exact vertical_bound _ h k

def multiplier (m p : ℕ) (x : ℝ) (east : Bool) :=
  if east then (1:ℝ) else factor m p x

lemma multiplier_pos (m p : ℕ) (x : ℝ) (e : Bool) : 0 ≤ multiplier m p x e := by
  have b := B_pos
  unfold multiplier factor
  split <;> positivity

lemma field_le (g : Counts.Grid L n row) (A : ℕ → ℝ) (m p : ℕ) (x : ℝ) (e : Bool) :
    |field L n m A e p x| ≤ multiplier m p x e * √(size L n A) := by
  cases e
  · exact vertical_bound _ (full_bound g _ _ _ _) (full_bound g _ _ _ _)
  · exact (full_bound g _ _ _ _).trans_eq (one_mul _).symm

lemma mult_le {X : ℝ} (m p : ℕ) (e : Bool) (h : |x| ≤ X) :
    multiplier m p x e ≤ (p:ℝ)+1 + B*X := by
  have u := mul_le_mul_of_nonneg_left h B_pos.le
  have t := mul_nonneg B_pos.le (abs_nonneg x)
  cases e
  · unfold multiplier factor
    simp only [Bool.false_eq_true,if_false]
    apply (div_le_self (by linarith) (by simp : 1 ≤ (m:ℝ)+1)).trans
    linarith only [u]
  · simp only [multiplier,if_true]
    linarith

theorem Spectrum.field_error (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (i : Fin 4) (e : Bool) (hp : p ≤ 14) (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) :
    |field L n m A e p x - approximant m (degree i) (vector L n A) e p x| ≤
      multiplier m p x e * (1/10^51 * √(size L n A)) := by
  have r := h.expand_error g i (by omega : p ≤ 15) lo hi
  cases e
  · exact vertical_error _ r (h.expand_error g i (by omega : p+1 ≤ 15) lo hi)
  · exact r.trans_eq (one_mul _).symm

theorem coarse (m : ℕ) (i : Fin 4) (e : Bool) (hp : p ≤ 15)
    (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) : multiplier m p x e ≤ 1900 := by
  have u : (p:ℝ) ≤ 15 := by exact_mod_cast hp
  have d := mult_le m p e (show |x| ≤ 1830 by rw [abs_of_nonneg lo];exact hi.trans (radius_range _).2)
  norm_num [B,inflation] at d
  linarith only [d,u]

end
end SphericalDesigns.Construction.Bessel
