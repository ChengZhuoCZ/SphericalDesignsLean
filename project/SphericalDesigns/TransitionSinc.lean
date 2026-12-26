import SphericalDesigns.Interval.TrigonometricEnclosure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Calculus.MeanValue
namespace SphericalDesigns.Construction.Transition
noncomputable section
open Real Set SphereCert.Support
private def A (x:ℝ):ℝ:=1/x-cos x/sin x
private def logS (x:ℝ):ℝ:=log x-log (sin x)
private lemma sin_pos_on {x:ℝ}(hx:x∈Ioc 0 (97/50:ℝ)):0<sin x:=
  sin_pos_of_pos_of_lt_pi hx.1 (by linarith [Real.pi_gt_three,hx.2])
private theorem A_deriv {x:ℝ}(hx:x∈Ioc 0 (97/50:ℝ)):
    HasDerivAt A (1/(sin x)^2-1/x^2) x:=by
  have sx:sin x≠0:=(sin_pos_on hx).ne'
  have nx:=hx.1.ne'
  have v:=((hasDerivAt_const x (1:ℝ)).div (hasDerivAt_id x) nx).sub ((Real.hasDerivAt_cos x).div (Real.hasDerivAt_sin x) sx)
  convert v using 1
  dsimp only [id_eq]
  have c:=sin_sq_add_cos_sq x
  field_simp [nx,sx]
  linear_combination -c*x^2
private theorem A_mono : MonotoneOn A (Ioc 0 (97/50:ℝ)):=by
  apply monotoneOn_of_deriv_nonneg (convex_Ioc ..)
  · exact fun x hx=>(A_deriv hx).continuousAt.continuousWithinAt
  · intro x hx;exact (A_deriv (interior_subset hx)).differentiableAt.differentiableWithinAt
  · intro x hx
    have h:=interior_subset hx
    rw[(A_deriv h).deriv]
    exact sub_nonneg.mpr (one_div_le_one_div_of_le (sq_pos_of_pos (sin_pos_on h)) (sq_le_sq₀ (sin_pos_on h).le h.1.le |>.mpr (sin_le h.1.le)))
private theorem A_nonneg {x:ℝ}(hx:x∈Ioc 0 (97/50:ℝ)):0≤A x:=by
  let f (u:ℝ):ℝ:=sin u-u*cos u
  have dv (u:ℝ):HasDerivAt f (u*sin u) u:=by
    convert (hasDerivAt_sin u).sub ((hasDerivAt_id u).mul (hasDerivAt_cos u)) using 1
    dsimp;ring
  have mon:MonotoneOn f (Icc 0 (97/50:ℝ)):=by
    apply monotoneOn_of_deriv_nonneg (convex_Icc ..)
    · exact fun u _=>(dv u).continuousAt.continuousWithinAt
    · exact fun u _=>(dv u).differentiableAt.differentiableWithinAt
    · intro u hu
      have b:=interior_subset hu
      rw[(dv u).deriv]
      exact mul_nonneg b.1 (sin_nonneg_of_nonneg_of_le_pi b.1 (by linarith [pi_gt_three,b.2]))
  have v:=mon (show (0:ℝ)∈Icc 0 (97/50:ℝ) by norm_num) ⟨hx.1.le,hx.2⟩ hx.1.le
  simp only[f,sin_zero,zero_mul,sub_zero] at v
  have w:=sin_pos_on hx
  dsimp[A]
  have eq:1/x-cos x/sin x=(sin x-x*cos x)/(x*sin x):=by field_simp [w.ne',hx.1.ne']
  rw[eq]
  exact div_nonneg v (mul_nonneg hx.1.le w.le)

private lemma sincos_endpoint :
    9325/10000 < sin (97/50:ℝ) ∧ -(361/1000:ℝ)<cos (97/50:ℝ):=by
  have p:=sinCos_dyadic_error (n:=19) (B:=10000) (x:=97/50)
    (by norm_num) (by norm_num) (by decide) (by decide)
  obtain ⟨sl,_⟩:=abs_le.mp p.1;obtain ⟨cl,_⟩:=abs_le.mp p.2
  norm_num [polyReal,trigSigns,Finset.sum_range_succ,Nat.factorial] at sl cl
  constructor <;> linarith

/-- Transition-strip version of manuscript p.22. Uniform, non-rounded bound for the logarithmic
derivative of reciprocal sinc throughout the whole physical parameter range. -/
theorem reciprocal_sinc_derivative {x:ℝ}(hx:x∈Ioc 0 (97/50:ℝ)):
    0≤1/x-cos x/sin x ∧ 1/x-cos x/sin x<903/1000:=by
  refine ⟨A_nonneg hx,(A_mono hx (show (97/50:ℝ)∈Ioc 0 (97/50:ℝ) by norm_num) hx.2).trans_lt ?_⟩
  unfold A
  obtain ⟨s,c⟩:=sincos_endpoint
  have sp:0<sin (97/50:ℝ):=by linarith
  rw[sub_lt_iff_lt_add]
  apply (div_lt_iff₀' (by norm_num:(0:ℝ)<97/50)).2
  field_simp [sp]
  linarith

lemma logS_deriv {x:ℝ}(hx:x∈Ioc 0 (97/50:ℝ)):HasDerivAt logS (A x) x:=by
  exact ((hasDerivAt_id x).log hx.1.ne').sub ((hasDerivAt_sin x).log (sin_pos_on hx).ne')

/-- A displacement at most .9/L changes the reciprocal sinc by strictly less
than one part in 1000 relatively, uniformly over L≥950; no interval arithmetic
or unchecked endpoint evaluation appears in the proof. -/
theorem relative_sinc {x y L:ℝ}(hx:x∈Ioc 0 (97/50:ℝ))(hy:y∈Ioc 0 (97/50:ℝ))
    (hL:950≤L)(d:|x-y|≤(9/10)/L):
    |(x/sin x)/(y/sin y)-1|<1/1000:=by
  have hl:‖logS x-logS y‖≤(903/1000)*‖x-y‖:=
    (convex_Ioc (0:ℝ) (97/50)).norm_image_sub_le_of_norm_deriv_le
      (fun _ h=>(logS_deriv h).differentiableAt)
      (fun u h=> by rw[(logS_deriv h).deriv,Real.norm_eq_abs,abs_of_nonneg (A_nonneg h)];exact (reciprocal_sinc_derivative h).2.le)
      hy hx
  rw[Real.norm_eq_abs,Real.norm_eq_abs] at hl
  have delta:|logS x-logS y|≤873/1000000:=by
    have b: (9/10)/L≤(9/10)/(950:ℝ):=div_le_div_of_nonneg_left (by norm_num) (by norm_num) hL
    linarith [d.trans b]
  have er (a b:ℝ)(sd:|logS a-logS b|≤873/1000000):exp (logS a-logS b)<1001/1000:=by
    have q:logS a-logS b≤873/1000000:=(le_abs_self _).trans sd
    refine (exp_le_exp.mpr q).trans_lt ((exp_bound_div_one_sub_of_interval (x:=873/1000000) (by norm_num) (by norm_num)).trans_lt ?_)
    norm_num
  have ue:=er x y delta
  have ve:=er y x (by rw[abs_sub_comm];exact delta)
  have ex (a:ℝ)(h:a∈Ioc 0 (97/50:ℝ)):exp (logS a)=a/sin a:=by rw[logS,exp_sub,exp_log h.1,exp_log (sin_pos_on h)]
  rw[exp_sub,ex x hx,ex y hy] at ue
  rw[exp_sub,ex x hx,ex y hy] at ve
  have q:=div_pos hx.1 (sin_pos_on hx);have r:=div_pos hy.1 (sin_pos_on hy)
  rw[abs_lt];constructor
  · have vs: (1000/1001:ℝ)<(x/sin x)/(y/sin y):=by
      rw[lt_div_iff₀ r]
      rw[div_lt_iff₀ q] at ve
      linarith
    linarith
  · linarith
end
end SphericalDesigns.Construction.Transition
