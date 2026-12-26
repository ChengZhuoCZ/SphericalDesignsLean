import SphericalDesigns.UniformSinc
import SphericalDesigns.UniformParameter
import Mathlib.Analysis.Complex.Trigonometric
namespace SphericalDesigns.Construction.Sampling
noncomputable section
open Real Complex SphereCert.Support
def cis (x:ℝ):ℂ:=⟨Real.cos x,Real.sin x⟩
def samplePair (a:ℝ)(u v:ℂ):ℝ:=(‖u+cis a*v‖^2+‖u+cis (-a)*v‖^2)/2

lemma pair_identity (a:ℝ)(u v:ℂ):
    samplePair a u v=‖u‖^2+‖v‖^2+2*Real.cos a*(u.re*v.re+u.im*v.im):=by
  simp only [samplePair,Complex.sq_norm,Complex.normSq_apply,Complex.add_re,Complex.add_im,
    Complex.mul_re,Complex.mul_im,cis,Real.cos_neg,Real.sin_neg]
  have h:=Real.sin_sq_add_cos_sq a
  linear_combination (v.re^2+v.im^2)*h

/-- The two-frequency fiber Gram matrix for two symmetrically offset sampling
sites, with the exact lower and upper eigenvalue bounds (p.18). -/
theorem fiber_bounds (a:ℝ)(u v:ℂ) (hn:0≤Real.cos a) :
    (1-Real.cos a)*(‖u‖^2+‖v‖^2) ≤ samplePair a u v ∧
    samplePair a u v≤(1+Real.cos a)*(‖u‖^2+‖v‖^2):=by
  rw[pair_identity]
  simp only [Complex.sq_norm,Complex.normSq_apply]
  have lo:0≤(u.re+v.re)^2+(u.im+v.im)^2:=by positivity
  have hi:0≤(u.re-v.re)^2+(u.im-v.im)^2:=by positivity
  constructor <;> nlinarith [mul_nonneg hn lo,mul_nonneg hn hi]

theorem uniform_fiber (a:ℝ)(u v:ℂ) (lo:(661/1250:ℝ)≤a) (hi:a≤Real.pi/2):
    (1-Real.cos (661/1250:ℝ))*(‖u‖^2+‖v‖^2)≤samplePair a u v ∧
    samplePair a u v≤2*(‖u‖^2+‖v‖^2):=by
  have cn:=Real.cos_nonneg_of_mem_Icc (x:=a) (by constructor <;> linarith [Real.pi_gt_three])
  have h:=fiber_bounds a u v cn
  have cc:Real.cos a≤Real.cos (661/1250:ℝ):=
    Real.strictAntiOn_cos.antitoneOn (by constructor <;> linarith [Real.pi_gt_three]) (by constructor <;> linarith [Real.pi_gt_three]) lo
  exact ⟨(mul_le_mul_of_nonneg_right (by linarith) (by positivity)).trans h.1,
    h.2.trans (mul_le_mul_of_nonneg_right (by linarith [Real.cos_le_one a]) (by positivity))⟩

private lemma cos_small : Real.cos (661/1250:ℝ)<86347/100000:=by
  have p:=sinCos_dyadic_error (n:=19) (B:=100000) (x:=661/1250)
    (by norm_num) (by norm_num) (by decide) (by decide)
  have h:=(abs_le.mp p.2).2
  norm_num [polyReal,trigSigns,Finset.sum_range_succ,Nat.factorial] at h
  linarith

/-- Square-root energy surviving the Taylor displacement bound. -/
def remaining (d:ℝ):ℝ:=Real.sqrt (1-Real.cos (661/1250:ℝ))-Real.sqrt 2*(Real.exp (1057/1000*d)-1)
private lemma remaining_lower {d:ℝ}(hl:0<1057/1000*d)(hu:1057/1000*d<1):
    (36949/100000:ℝ)-(1415/1000)*(1/(1-1057/1000*d)-1)<remaining d:=by
  have hh:0≤1-Real.cos (661/1250:ℝ):=by linarith [Real.cos_le_one (661/1250:ℝ)]
  have ht:=Real.sq_sqrt hh
  have hroot:36949/100000<Real.sqrt (1-Real.cos (661/1250:ℝ)):=by
    nlinarith [cos_small,Real.sqrt_nonneg (1-Real.cos (661/1250:ℝ))]
  have htwo:Real.sqrt 2≤1415/1000:=by
    nlinarith [Real.sq_sqrt (show (0:ℝ)≤2 by norm_num),Real.sqrt_nonneg 2]
  have expbound:=Real.exp_bound_div_one_sub_of_interval hl.le hu
  have ne:0≤Real.exp (1057/1000*d)-1:=by linarith [Real.one_le_exp hl.le]
  have er:Real.sqrt 2*(Real.exp (1057/1000*d)-1)≤1415/1000*(1/(1-1057/1000*d)-1):=
    (mul_le_mul_of_nonneg_right htwo ne).trans (mul_le_mul_of_nonneg_left (by linarith) (by norm_num))
  unfold remaining;linarith

/-- Both numerical lower energy thresholds from the manuscript. -/
theorem displacement_thresholds : 106/1000<(remaining (26/1000))^2 ∧
    70/1000<(remaining (652/10000))^2:=by
  have a:=remaining_lower (d:=26/1000) (by norm_num) (by norm_num)
  have b:=remaining_lower (d:=652/10000) (by norm_num) (by norm_num)
  norm_num at a b
  constructor <;> nlinarith
end
end SphericalDesigns.Construction.Sampling
