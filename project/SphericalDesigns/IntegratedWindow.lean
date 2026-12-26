import SphericalDesigns.WindowNormalization
import SphericalDesigns.PolarEnergy
namespace SphericalDesigns.Construction.Window
open Real MeasureTheory Set PolarSampling
noncomputable section
attribute [local fun_prop] K_continuous
/-- All but 16/10000 of the actual K² mass is already present in
the radius-130 window. Uses the true Fourier normalization, not a postulate. -/
theorem central_mass : 9984/10000 < ∫x in (-130:ℝ)..130,(K x)^2:=by
  let f:=fun x:ℝ=>(K x)^2
  have h:=both_physical_moments 0 (by decide) (T:=130) (by unfold speed;linarith[pi_lt_d6])
  simp only[pow_zero,one_mul] at h
  have i:=window_K_integrable
  have a:=intervalIntegral.integral_Iic_add_Ioi (b:=(130:ℝ)) i.integrableOn i.integrableOn
  have v:=intervalIntegral.integral_Iic_sub_Iic (a:=(-130:ℝ)) (b:=(130:ℝ)) i.integrableOn i.integrableOn
  rw[integral_Iic_eq_integral_Iio (x:=(-130:ℝ))] at v
  rw[physical_unit_mass] at a
  linarith only[a,v,h,losses.2.2.2.2]

def weightedWindow (L b y:ℝ):ℝ:=∫z in b..π*L-b,weight L z*(K (y-z))^2

private lemma reflected_window (L y:ℝ)(f:ℝ→ℝ)(hf:Continuous f)(even:∀u,f (-u)=f u):
  (∫u in (-130:ℝ)..130,weight L (y+u)*f u)=
    ∫u in (-130:ℝ)..130,weight L y*cos (u/L)*f u:=by
  let g:=fun u=>weight L (y+u)*f u
  let q:=fun u=>weight L y*cos (u/L)*f u
  have cg:Continuous g:=by dsimp[g, weight];fun_prop
  have cq:Continuous q:=by dsimp[q, weight];fun_prop
  have eqn (h:ℝ→ℝ)(ch:Continuous h):
    (∫u in (-130:ℝ)..130,h u)=∫u in (0:ℝ)..130,h (-u)+h u:=by
    have neg: (∫u in (-130:ℝ)..0,h u)=(∫u in (0:ℝ)..130,h (-u)):=by rw[intervalIntegral.integral_comp_neg];simp
    rw[←intervalIntegral.integral_add_adjacent_intervals (ch.intervalIntegrable (μ:=volume) (-130) 0)
      (ch.intervalIntegrable (μ:=volume) 0 130),neg]
    exact (intervalIntegral.integral_add (f:=fun x:ℝ=>h (-x)) (g:=h) ((ch.comp continuous_neg).intervalIntegrable ..) (ch.intervalIntegrable ..)).symm
  change (∫u in (-130:ℝ)..130,g u)=∫u in (-130:ℝ)..130,q u
  rw[eqn g cg,eqn q cq];apply intervalIntegral.integral_congr
  intro x _;dsimp[g,q,weight];rw[even];simp only[add_div,sin_add,neg_div,cos_neg,sin_neg];ring

/-- Page 19 window estimate for the genuine, substantiating weight. Works for
L≥950 (and in particular for the published L≥1000); if the integration region
is reversed there is, correctly, no y satisfying the stated interior bounds. -/
theorem integrated_weight_inner {L b y:ℝ}(hl:950≤L)(hb:0≤b)(lo:b+130≤y)(hi:y+130≤π*L-b):
    98/100*weight L y≤weightedWindow L b y:=by
  let g:=fun z:ℝ=>weight L z*(K (y-z))^2
  have c:Continuous g:=by dsimp[g,weight];fun_prop (disch:=positivity) 
  have lp:0<L:=by linarith
  have wpos:∀z∈Icc 0 (π*L),0≤weight L z:=fun z hz=>mul_nonneg lp.le
    (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hz.1 lp.le) ((div_le_iff₀ lp).2 hz.2))
  have wy:=wpos y ⟨by linarith,by linarith⟩
  have crop:(∫z in y-130..y+130,g z)≤weightedWindow L b y:=by
    apply intervalIntegral.integral_mono_interval (by linarith) (by linarith) hi _ (c.intervalIntegrable ..)
    filter_upwards[ae_restrict_mem (μ:=volume) measurableSet_Ioc] with z hz
    exact mul_nonneg (wpos _ ⟨hb.trans hz.1.le,by linarith[hz.2]⟩) (sq_nonneg _)
  have shift:(∫z in y-130..y+130,g z)=∫u in (-130:ℝ)..130,weight L (y+u)*(K u)^2:=by
    have k:=intervalIntegral.integral_comp_add_right (a:=(-130:ℝ)) (b:=(130:ℝ)) g y
    rw[show y-130=(-130:ℝ)+y by ring,add_comm y 130,←k]
    apply intervalIntegral.integral_congr
    intro u _;dsimp[g];rw[show y-(u+y)=-u by ring,K_even,add_comm u y]
  have main:=reflected_window L y (fun u=>(K u)^2) (K_continuous.pow _) (by simp[K_even])
  have trig {u:ℝ}(hx:u∈Icc (-130:ℝ) 130): 99/100≤cos (u/L):=by
    have ab:|u|≤130:=abs_le.mpr hx
    have uL:|u/L|≤130/950:=by rw[abs_div,abs_of_pos lp];exact div_le_div₀ (by norm_num) ab (by norm_num) hl
    have sq: (u/L)^2 ≤ (130/950:ℝ)^2:=by simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg _) (by norm_num)).2 uL
    nlinarith only[sq,one_sub_sq_div_two_le_cos (x:=u/L)]
  have lower:(99/100*weight L y)*(∫u in (-130:ℝ)..130,(K u)^2) ≤
      ∫u in (-130:ℝ)..130,weight L y*cos (u/L)*(K u)^2:=by
    rw[←intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_mono_on (by norm_num) ((continuous_const.mul (K_continuous.pow _)).intervalIntegrable ..)
      (by apply Continuous.intervalIntegrable;fun_prop (disch:=positivity))
    intro u hu
    simpa only[mul_comm (weight L y) (cos (u/L))] using mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (trig hu) wy) (sq_nonneg (K u))
  rw[shift,main] at crop
  have b0:=mul_le_mul_of_nonneg_left central_mass.le (mul_nonneg (by norm_num:(0:ℝ)≤99/100) wy)
  nlinarith only[b0,lower,crop,wy]
end
end SphericalDesigns.Construction.Window
