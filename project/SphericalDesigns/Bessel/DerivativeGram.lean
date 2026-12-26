import SphericalDesigns.Bessel.Integrals

/-! The derivative-component Gram entries and the diagonal seed errors.
We use the regular equation all the way to the lower endpoint. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Set Transition Low
noncomputable section
set_option maxHeartbeats 1500000

def dfn (i k : ℕ) (v : ℝ) := v*radial' i v*radial' k v
def boundary (i k : ℕ) (v : ℝ) :=
  (v*(radial' i v*radial k v + radial i v*radial' k v) - radial i v*radial k v)/2
def U (i k : ℕ) (b : ℝ) :=
  I 3 i k b - ((eigen i+eigen k)/2)*I 1 i k b +
    b^2/2*(jv i b*jv k b + b*dj i b*jv k b + b*jv i b*dj k b)

@[fun_prop] lemma dfn_cont (i k : ℕ) : Continuous (dfn i k) := by unfold dfn;fun_prop

lemma boundary_eq (i k : ℕ) (v : ℝ) :
    boundary i k v = v^2/2*(jv i v*jv k v + v*dj i v*jv k v + v*jv i v*dj k v) := by
  simp only [boundary,radial',radial]
  ring

lemma boundary_diff (i k : ℕ) (v : ℝ) : HasDerivAt (boundary i k)
    (dfn i k v - fn 3 i k v + (eigen i+eigen k)/2 * fn 1 i k v) v := by
  have d := ((radial'_diff i v).mul (radial_diff k v)).add
    ((radial_diff i v).mul (radial'_diff k v))
  convert (((hasDerivAt_id' v).mul d).sub ((radial_diff i v).mul (radial_diff k v))).div_const 2 using 1
  simp only [dfn,fn,Pi.add_apply,Pi.mul_apply,radial]
  linarith only [congrArg (fun y => v*jv k v*y) (equation i v),
    congrArg (fun y => v*jv i v*y) (equation k v)]

theorem derivative_gram (i k : ℕ) (b : ℝ) : (∫ v in (0:ℝ)..b, dfn i k v) = U i k b := by
  have d := (dfn_cont i k).sub (fn_cont 3 i k)
  have u := (continuous_const (y:=(eigen i+eigen k)/2)).mul (fn_cont 1 i k)
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=b) (f:=boundary i k)
    (f':=fun v => dfn i k v - fn 3 i k v + (eigen i+eigen k)/2 * fn 1 i k v)
    (fun x _ => boundary_diff i k x) ((d.add u).intervalIntegrable ..)
  rw [intervalIntegral.integral_add (d.intervalIntegrable ..) (u.intervalIntegrable ..),
    intervalIntegral.integral_sub ((dfn_cont ..).intervalIntegrable ..)
      ((fn_cont ..).intervalIntegrable ..),intervalIntegral.integral_const_mul,
    show boundary i k 0 = 0 by simp [boundary_eq],boundary_eq] at e
  unfold U I
  linarith only [e]

variable {b v : ℝ} {r : ℕ}

lemma radius (i : Fin 4) : B*(τ (g2 i):ℝ) ≤ 2000 := by
  have h := mul_le_mul_of_nonneg_left (radius_range (g2 i)).2 B_pos.le
  norm_num [B,inflation] at h ⊢
  linarith only [h]

lemma small_square (i : Fin 4) (lo : 0 ≤ v) (hi : v ≤ B*(τ (g2 i):ℝ)) :
    jv (degree i) v ^ 2 ≤ 1/10^102 := by
  have e := uniform_tail i (div_nonneg lo B_pos.le) ((div_le_iff₀ B_pos).mpr (by rwa [mul_comm]))
  have q : tail (degree i) (v/B) ≤ 1/10^102 :=
    (tail_mono (by omega : degree i+1-15 ≤ degree i) _).trans e
  refine le_trans ?_ ((mass_le _ _).trans q)
  exact le_mul_of_one_le_left (sq_nonneg _) (show 1 ≤ dim (degree i) by simp [dim])

lemma small_entry (i : Fin 4) (hr : r ≤ 3) (lo : 0 ≤ v) (hi : v ≤ B*(τ (g2 i):ℝ)) :
    |fn r (degree i) (degree i) v| ≤ 2000^3 * (1/10^102:ℝ) := by
  rw [fn,mul_assoc,←sq,abs_mul,abs_of_nonneg (pow_nonneg lo _),abs_of_nonneg (sq_nonneg _)]
  exact mul_le_mul ((pow_le_pow_left₀ lo (hi.trans (radius i)) _).trans
    (pow_le_pow_right₀ (by norm_num) hr)) (small_square i lo hi) (sq_nonneg _) (by norm_num)

theorem diagonal_seed (i : Fin 4) (hr : r ≤ 3) (lo : 0 ≤ b) (hi : b ≤ B*(τ (g2 i):ℝ)) :
    |I r (degree i) (degree i) b| ≤ 1/10^88 := by
  rw [I,←Real.norm_eq_abs]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const
    (C:=2000^3 * (1/10^102:ℝ)) ?_).trans ?_
  · intro v hv
    rw [uIoc_of_le lo] at hv
    rw [Real.norm_eq_abs]
    exact small_entry i hr hv.1.le (hv.2.trans hi)
  · rw [sub_zero,abs_of_nonneg lo]
    linarith only [hi.trans (radius i)]

end
end SphericalDesigns.Construction.Bessel
