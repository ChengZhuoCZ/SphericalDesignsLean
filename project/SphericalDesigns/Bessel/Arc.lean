import SphericalDesigns.Bessel.Taylor

/-! Passing from both true arc integrals in (7) to finite quadratic
forms. The numerical estimates are uniform over both ranges of radii. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Set Transition Low
noncomputable section
set_option maxHeartbeats 1400000

def integrand (m N : ℕ) (a : ℕ → ℝ) (x : ℝ) :=
  x * (approximant m N a false 0 x ^ 2 + approximant m N a true 0 x ^ 2)

def integral (m N : ℕ) (a : ℕ → ℝ) (T : ℝ) :=
  ∫ x in (0:ℝ)..T, integrand m N a x

def target (i : Fin 4) (m : ℕ) (a : ℕ → ℝ) :=
  ((poleC i:ℝ)+(outerV i:ℝ))*integral m (degree i) a (τ (g1 i)) -
    (outerV i:ℝ)*integral m (degree i) a (τ (g2 i))

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool} {A : ℕ → ℝ}
    {x T : ℝ} {p : ℕ}

lemma Chain.cont {F : Jets} (c : Chain F) (p : ℕ) : Continuous (F p) :=
  continuous_iff_continuousAt.mpr fun x => (c p x).continuousAt

lemma int_cont (m N : ℕ) (a : ℕ → ℝ) : Continuous (integrand m N a) :=
  continuous_id.mul ((((approx_chain m N a false).cont 0).pow 2).add
    (((approx_chain m N a true).cont 0).pow 2))

lemma sq_close {u w r : ℝ} (h : |u| ≤ 1900*r) (c : |u-w| ≤ 1/10^47*r) :
    |u^2-w^2| ≤ 1/10^43*r^2 := by
  have p : 0 ≤ r := by linarith only [h,abs_nonneg u]
  have b : |u+w| ≤ 4000*r := by
    rw [abs_le] at h c ⊢
    constructor <;> linarith only [h.1,h.2,c.1,c.2,p]
  rw [sq_sub_sq,abs_mul]
  have q := mul_le_mul b c (abs_nonneg _) (by positivity)
  exact q.trans (by linarith only [sq_nonneg r])

lemma Spectrum.diff_le (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (i : Fin 4) (e : Bool) (hp : p ≤ 14) (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) :
    |field L n m A e p x - approximant m (degree i) (vector L n A) e p x| ≤
      1/10^47 * √(size L n A) := by
  refine (h.field_error g i e hp lo hi).trans ?_
  rw [←mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (sqrt_nonneg _)
  linarith only [coarse m i e (by omega : p ≤ 15) lo hi]

lemma Spectrum.square_le (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (i : Fin 4) (e : Bool) (hp : p ≤ 14) (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) :
    |field L n m A e p x ^ 2 - approximant m (degree i) (vector L n A) e p x ^ 2| ≤
      1/10^43 * size L n A := by
  have t := (field_le g A m p x e).trans (mul_le_mul_of_nonneg_right
    (coarse m i e (by omega : p ≤ 15) lo hi) (sqrt_nonneg _))
  exact (sq_close t (h.diff_le g i e hp lo hi)).trans_eq (by rw [sq_sqrt (size_pos g A)])

lemma Spectrum.point_error (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (i : Fin 4) (lo : 0 ≤ x) (hi : x ≤ (τ (g2 i):ℝ)) :
    |arcDensity m L n v s x - integrand m (degree i) (vector L n A) x| ≤
      1/10^39 * size L n A := by
  have d := h.square_le g i false (by decide : 0 ≤ 14) lo hi
  have u := h.square_le g i true (by decide : 0 ≤ 14) lo hi
  simp only [h.field_eq g,Bool.false_eq_true,if_false,if_true] at d u
  rw [arcDensity,integrand,←mul_sub,add_sub_add_comm,abs_mul,abs_of_nonneg lo]
  have b := (abs_add_le ..).trans (add_le_add d u)
  have e := mul_le_mul (hi.trans (radius_range _).2) b (abs_nonneg _) (by norm_num)
  exact e.trans (by linarith only [size_pos g A])

theorem Spectrum.integral_le (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (top : m+1+k < L) (i : Fin 4) (lo : 0 ≤ T) (hi : T ≤ (τ (g2 i):ℝ)) :
    |arc m L n v s T - integral m (degree i) (vector L n A) T| ≤
      1/10^35 * size L n A := by
  rw [arc,integral,←intervalIntegral.integral_sub ((arc_cont top n v s).intervalIntegrable ..)
    ((int_cont ..).intervalIntegrable ..),←Real.norm_eq_abs]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const
    (C:=1/10^39 * size L n A) ?_).trans ?_
  swap
  · rw [sub_zero,abs_of_nonneg lo]
    have p := size_pos g A
    linarith only [p,mul_le_mul_of_nonneg_left (hi.trans (radius_range _).2) p]
  · intro x hx
    rw [uIoc_of_le lo] at hx
    rw [Real.norm_eq_abs]
    exact h.point_error g i hx.1.le (hx.2.trans hi)

theorem Spectrum.target_le (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (top : m+1+k < L) (i : Fin 4) :
    modelTarget m L n v s i ≤ target i m (vector L n A) + 1/10^35 * size L n A := by
  have l := abs_le.mp (h.integral_le g top i (radius_range _).1.le (radii i))
  have r := abs_le.mp (h.integral_le g top i (radius_range _).1.le le_rfl)
  have c : 0 ≤ (poleC i:ℝ) := Rat.cast_nonneg.mpr (by fin_cases i <;> decide +kernel)
  have d : 0 ≤ (outerV i:ℝ) := Rat.cast_nonneg.mpr (by fin_cases i <;> decide +kernel)
  have e : (poleC i:ℝ)+2*(outerV i:ℝ) ≤ 1 := by
    have u : poleC i + 2*outerV i ≤ 1 := by fin_cases i <;> decide +kernel
    exact_mod_cast u
  unfold modelTarget annulus target
  linarith only [mul_le_mul_of_nonneg_left l.2 (add_nonneg c d),
    mul_le_mul_of_nonneg_left r.1 d,mul_le_mul_of_nonneg_right e (size_pos g A)]

end
end SphericalDesigns.Construction.Bessel
