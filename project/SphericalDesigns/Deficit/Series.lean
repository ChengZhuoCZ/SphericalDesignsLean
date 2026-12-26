import SphericalDesigns.PolarPhiBound
import SphericalDesigns.PolarRemovable

/-! A stable real evaluation of the polar defect. Normalized central
differences are computed without subtracting neighboring reciprocals. -/
namespace SphericalDesigns.Construction.Deficit
open Real Finset PolarSinc
noncomputable section
set_option maxHeartbeats 1200000

def avg (z t : ℝ) (k : ℕ) := ((z+t)^k+(z-t)^k)/2
def slope (z t : ℝ) (k : ℕ) := ((z+t)^k-(z-t)^k)/(2*t)
def phi (x : ℝ) := ((sinc x)⁻¹-1)/x
def R (z t : ℝ) := ((sinc (3*(z+t)))⁻¹+(sinc (3*(z-t)))⁻¹)/2
def P (z t : ℝ) := (3*phi (3*(z+t))-3*phi (3*(z-t)))/(2*t)

lemma avg_zero (z t : ℝ) : avg z t 0 = 1 := by norm_num [avg]
lemma slope_zero (z t : ℝ) : slope z t 0 = 0 := by simp [slope]
lemma avg_succ (z t : ℝ) (ht : 0 < t) (k : ℕ) :
    avg z t (k+1) = z*avg z t k + t^2*slope z t k := by
  unfold avg slope;rw [pow_succ,pow_succ];field_simp;ring
lemma slope_succ (z t : ℝ) (ht : 0 < t) (k : ℕ) :
    slope z t (k+1) = avg z t k + z*slope z t k := by
  unfold avg slope;rw [pow_succ,pow_succ];field_simp;ring

lemma as_sinc (u : ℝ) : sincC u = (sinc u:ℂ) := by
  by_cases e : u = 0
  · simp [sincC,e]
  rw [sincC,if_neg (Complex.ofReal_ne_zero.mpr e),sinc_of_ne_zero e,
    Complex.ofReal_div,Complex.ofReal_sin]

lemma as_phi (u : ℝ) : phiC u = (phi u:ℂ) := by
  rw [phiC,as_sinc,phi,Complex.ofReal_div,Complex.ofReal_sub,Complex.ofReal_inv,Complex.ofReal_one]

lemma series_r {z : ℝ} (h : |z| < 1) :
    HasSum (fun n : ℕ => (weighted n:ℝ)*z^(2*n)) (sinc (3*z))⁻¹ := by
  have u : ‖((3*z:ℝ):ℂ)‖ < 3 := by
    rw [Complex.norm_real,Real.norm_eq_abs,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<3)]
    linarith
  have a := weighted_sum _ u
  rw [as_sinc,← Complex.ofReal_inv] at a
  refine (Complex.hasSum_re a).congr_fun ?_
  intro n
  have e : cscale ((3*z:ℝ):ℂ) = (z:ℂ)^2 := by unfold cscale;push_cast;ring
  rw [e,←pow_mul,←Complex.ofReal_pow,←Complex.ofReal_ratCast,←Complex.ofReal_mul,Complex.ofReal_re]

lemma series_p {z : ℝ} (h : |z| < 1) :
    HasSum (fun n : ℕ => (weighted (n+1):ℝ)*z^(2*n+1)) (3*phi (3*z)) := by
  have u : ‖((3*z:ℝ):ℂ)‖ < 3 := by
    rw [Complex.norm_real,Real.norm_eq_abs,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<3)]
    linarith
  have a := (phi_sum _ u).mul_left ((3:ℝ):ℂ)
  rw [as_phi,← Complex.ofReal_mul] at a
  refine (Complex.hasSum_re a).congr_fun ?_
  intro n
  have e : ((3*z:ℝ):ℂ) / 3 = (z:ℂ) := by push_cast;ring
  rw [phiTerm,e,← mul_assoc, Complex.ofReal_ofNat,mul_div_cancel₀ _ (by norm_num : (3:ℂ) ≠ 0),
    ←Complex.ofReal_pow,←Complex.ofReal_ratCast,←Complex.ofReal_mul,Complex.ofReal_re]

variable {z t : ℝ}
lemma series_R (p : |z+t| < 1) (m : |z-t| < 1) :
    HasSum (fun n : ℕ => (weighted n:ℝ)*avg z t (2*n)) (R z t) := by
  refine (((series_r p).add (series_r m)).div_const 2).congr_fun ?_
  intro n;rw [avg];ring

lemma series_P (p : |z+t| < 1) (m : |z-t| < 1) :
    HasSum (fun n : ℕ => (weighted (n+1):ℝ)*slope z t (2*n+1)) (P z t) := by
  refine (((series_p p).sub (series_p m)).div_const (2*t)).congr_fun ?_
  intro n;rw [slope];ring

end
end SphericalDesigns.Construction.Deficit
