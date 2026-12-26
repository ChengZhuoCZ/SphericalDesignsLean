import SphericalDesigns.AngularMajorant
import SphericalDesigns.PolarXUniversal

/-! Keeping the cancellation between the two terms of X* uniform as
the inverse degree tends to zero. -/
namespace SphericalDesigns.Construction.Deficit
open Real Transition.Geom Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 1200000

lemma cosine_half {e : ℝ} (ep : 0 < e) (eu : e ≤ 1/1000) :
    1-1/8000000 ≤ cos (e/2) ∧ cos (e/2) ≤ 1 := by
  refine ⟨?_,cos_le_one _⟩
  have a := pow_le_pow_left₀ ep.le eu 2
  nlinarith only [a,one_sub_sq_div_two_le_cos (x:=e/2)]

lemma secant {e : ℝ} (ep : 0 < e) (eu : e ≤ 1/1000) :
    |1/cos (e/2) - 1 - e^2/8| ≤ e^4/32 := by
  let d := cos (e/2)
  have dl : 1-e^2/8 ≤ d := by dsimp [d]; nlinarith only [one_sub_sq_div_two_le_cos (x:=e/2)]
  have du : d ≤ 1-e^2/8+e^4/384 := by
    dsimp [d]; nlinarith only [cos_before_quartic (show 0 ≤ e/2 by positivity)]
  have dm : 1/2 ≤ d := by linarith only [(cosine_half ep eu).1]
  have dp : 0 < d := by linarith only [dm]
  have a : 1-d ≤ 1/d-1 := by
    rw [div_sub_one dp.ne', le_div_iff₀ dp]
    nlinarith only [sq_nonneg (1-d)]
  have b : 1/d-1 ≤ e^2/8+e^4/32 := by
    rw [div_sub_one dp.ne',div_le_iff₀ dp]
    nlinarith only [dl,mul_le_mul_of_nonneg_left dl (sq_nonneg e),
      mul_le_mul_of_nonneg_left dm (show 0 ≤ e^4 by positivity)]
  change |1/d-1-e^2/8| ≤ _
  rw [abs_le]
  constructor
  · linarith only [du,a,show 0 ≤ e^4 by positivity]
  · linarith only [b]

lemma small_sinc {x : ℝ} (xp : 0 < x) :
    |1-sin x/x-x^2/6| ≤ x^4/120 := by
  rw [abs_le]
  constructor
  · have a : sin x/x ≤ 1-x^2/6+x^4/120 := by
      rw [div_le_iff₀ xp]; linarith only [sin_before_quintic xp.le]
    linarith only [a]
  · have a : 1-x^2/6 ≤ sin x/x := by
      rw [le_div_iff₀ xp]; linarith only [sin_cubic_lower _ xp.le]
    linarith only [a,show 0 ≤ x^4 by positivity]

lemma x_close {L H : ℝ} (lo : 1000 ≤ L) (hp : 0 < H) (hu : H ≤ 149/100) :
    |xStar L H (1/L)/(4*H) - (1/16+H^2/12)| ≤ 1/10^7 := by
  let e := 1/L
  have lp : 0 < L := by linarith
  have ep : 0 < e := by unfold e; positivity
  have eu : e ≤ 1/1000 := one_div_le_one_div_of_le (by norm_num) lo
  have r : (H*e)^4 ≤ 6*e^4 := by
    rw [mul_pow]
    exact mul_le_mul_of_nonneg_right ((pow_le_pow_left₀ hp.le hu 4).trans (by norm_num))
      (by positivity)
  have u := abs_add_le (1/cos (e/2)-1-e^2/8) (1-sin (H*e)/(H*e)-(H*e)^2/6)
  have b := u.trans (add_le_add (secant ep eu) (small_sinc (mul_pos hp ep)))
  have a : xStar L H e/(4*H)-(1/16+H^2/12) =
      ((1/cos (e/2)-1-e^2/8)+(1-sin (H*e)/(H*e)-(H*e)^2/6))/(2*e^2) := by
    dsimp [xStar,cPrime,e]
    have cp : 0 < cos (1/L/2) := by linarith only [(cosine_half ep eu).1]
    field_simp
    ring
  rw [a,abs_div,abs_of_pos (show 0 < 2*e^2 by positivity),div_le_iff₀ (by positivity)]
  apply b.trans
  have v := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ep.le eu 2) (sq_nonneg e)
  nlinarith only [r,v,sq_nonneg e]

end
end SphericalDesigns.Construction.Deficit
