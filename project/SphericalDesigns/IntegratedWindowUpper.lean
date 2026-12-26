import SphericalDesigns.IntegratedWindow
namespace SphericalDesigns.Construction.Window
open Real MeasureTheory Set PolarSampling
noncomputable section
attribute [local fun_prop] K_continuous
private lemma reflected_arbitrary (L y R:ℝ)(f:ℝ→ℝ)(hf:Continuous f)(even:∀u,f (-u)=f u):
  (∫u in (-R)..R,weight L (y+u)*f u)=
    ∫u in (-R)..R,weight L y*cos (u/L)*f u:=by
  let g:=fun u=>weight L (y+u)*f u
  let q:=fun u=>weight L y*cos (u/L)*f u
  have cg:Continuous g:=by dsimp[g, weight];fun_prop
  have cq:Continuous q:=by dsimp[q, weight];fun_prop
  have eqn (h:ℝ→ℝ)(ch:Continuous h):
    (∫u in (-R)..R,h u)=∫u in (0:ℝ)..R,h (-u)+h u:=by
    have neg: (∫u in (-R)..0,h u)=(∫u in (0:ℝ)..R,h (-u)):=by rw[intervalIntegral.integral_comp_neg];simp
    rw[←intervalIntegral.integral_add_adjacent_intervals (ch.intervalIntegrable (μ:=volume) (-R) 0)
      (ch.intervalIntegrable (μ:=volume) 0 R),neg]
    exact (intervalIntegral.integral_add (f:=fun x:ℝ=>h (-x)) (g:=h) ((ch.comp continuous_neg).intervalIntegrable ..) (ch.intervalIntegrable ..)).symm
  change (∫u in (-R)..R,g u)=∫u in (-R)..R,q u
  rw[eqn g cg,eqn q cq];apply intervalIntegral.integral_congr
  intro x _;dsimp[g,q,weight];rw[even];simp only[add_div,sin_add,neg_div,cos_neg,sin_neg];ring

/-- Physical w is 1-Lipschitz, including outside the fundamental interval. -/
lemma weight_increment {L:ℝ}(lp:0<L)(u y:ℝ): |weight L (y+u)-weight L y|≤|u|:=by
  rw[weight,weight,←mul_sub,abs_mul,abs_of_pos lp,sin_sub_sin,abs_mul,abs_mul]
  have eq:(y+u)/L-y/L=u/L:=by ring
  rw[eq]
  calc
    _≤L*(|2| *|(u/L)/2| *1):=mul_le_mul_of_nonneg_left (mul_le_mul (mul_le_mul_of_nonneg_left abs_sin_le_abs (abs_nonneg _)) (abs_cos_le_one _) (abs_nonneg _) (mul_nonneg (abs_nonneg _) (abs_nonneg _))) lp.le
    _=|u|:=by rw[abs_div,abs_div,abs_of_pos lp];norm_num;field_simp

private lemma tail_crop {R z:ℝ}(hv:2*π<speed*R)(h:R≤z):
    (∫u in R..z,|u| *(K u)^2)≤∫u in Ioi R,|u| *(K u)^2:=by
  have hn:0<R:=by unfold speed at hv;linarith[pi_pos]
  have ig:IntegrableOn (fun y:ℝ=>|y| *(K y)^2) (Ioi R):=by
    apply (moments_one_side 1 (by decide) hv).1.congr_fun _ measurableSet_Ioi
    intro q hq;dsimp;rw[abs_of_pos (hn.trans hq),pow_one]
  rw[intervalIntegral.integral_of_le h]
  exact setIntegral_mono_set ig (Filter.Eventually.of_forall (fun x=>mul_nonneg (abs_nonneg _) (sq_nonneg _)))
    (Filter.Eventually.of_forall (fun _ hx=>hx.1))

/-- Integrated-weight estimate at all retained sites, p.19. No whole-line
cancellation outside the sphere is postulated: explicitly pair the symmetric
central interval, dominate the two remaining positive tails separately, then
use exact K² mass and its certified first moment. -/
theorem integrated_weight_outer {L b y:ℝ}(lb:0<L)(hb:0≤b)(bhi:b≤π*L)
    (lo:255≤y)(hi:y+255≤π*L):weightedWindow L b y<weight L y+1/1000:=by
  let P:=π*L;let f:=fun u:ℝ=>(K u)^2;let g:=fun u:ℝ=>weight L (y+u)*f u
  let H:=fun u:ℝ=>(weight L (y+u)-weight L y)*f u
  let q:=fun z:ℝ=>weight L z*(K (y-z))^2
  have cf:Continuous f:=K_continuous.pow _
  have cg:Continuous g:=by dsimp[g,f,weight];fun_prop (disch:=positivity)
  have ch:Continuous H:=by dsimp[H,f,weight];fun_prop (disch:=positivity)
  have cq:Continuous q:=by dsimp[q,weight];fun_prop (disch:=positivity)
  have wpos:∀z∈Icc 0 P,0≤weight L z:=fun z hz=>mul_nonneg lb.le
    (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hz.1 lb.le) ((div_le_iff₀ lb).2 hz.2))
  have wy:=wpos y ⟨by linarith,by dsimp[P];linarith⟩
  have cff:∀u,f (-u)=f u:=by simp[f,K_even]
  have non:0≤ᵐ[volume.restrict (Ioc 0 P)] q:=by
    filter_upwards[ae_restrict_mem (μ:=volume) measurableSet_Ioc] with z hz
    exact mul_nonneg (wpos _ ⟨hz.1.le,hz.2⟩) (sq_nonneg _)
  by_cases ord:b≤P-b
  · have crop:weightedWindow L b y ≤ ∫z in (0:ℝ)..P,q z:=by
      apply intervalIntegral.integral_mono_interval hb ord (by linarith) non (cq.intervalIntegrable ..)
    have shift:(∫z in (0:ℝ)..P,q z)=∫u in (-y)..P-y,g u:=by
      have k:=intervalIntegral.integral_comp_add_right (a:=(-y)) (b:=P-y) q y
      rw[neg_add_cancel,sub_add_cancel] at k;rw[←k]
      apply intervalIntegral.integral_congr;intro u _
      dsimp[q,g,f];rw[show y-(u+y)=-u by ring,K_even,add_comm u y]
    let cf0:=fun u=>weight L y*f u
    have c0:Continuous cf0:=continuous_const.mul cf
    have rel:g=fun u=>cf0 u+H u:=by ext u;dsimp[g,H,cf0];ring
    have inner:(∫u in (-255:ℝ)..255,H u)≤0:=by
      have rh:=reflected_arbitrary L y 255 f cf cff
      have w: (∫u in (-255:ℝ)..255,g u)≤∫u in (-255:ℝ)..255,cf0 u:=by
        rw[show (∫u in (-255:ℝ)..255,g u)=_ from rh]
        apply intervalIntegral.integral_mono_on (by norm_num)
          (Continuous.intervalIntegrable (by fun_prop (disch:=positivity)) ..) (c0.intervalIntegrable ..)
        intro u _
        exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right wy (cos_le_one _)) (sq_nonneg _)
      rw[rel,intervalIntegral.integral_add (c0.intervalIntegrable ..) (ch.intervalIntegrable ..)] at w
      linarith
    let F:=fun u:ℝ=>|u| *f u
    have cF:Continuous F:=continuous_abs.mul cf
    have hle (a c:ℝ)(ha:a≤c):(∫u in a..c,H u)≤∫u in a..c,F u:=by
      apply intervalIntegral.integral_mono ha (ch.intervalIntegrable ..) (cF.intervalIntegrable ..)
      intro u;exact mul_le_mul_of_nonneg_right ((le_abs_self _).trans (weight_increment lb u y)) (sq_nonneg _)
    have he:F=(fun u=>F (-u)):=by ext u;dsimp[F];rw[abs_neg,cff]
    have left:(∫u in (-y)..(-255:ℝ),F u)=∫u in (255:ℝ)..y,F u:=by
      have z:=intervalIntegral.integral_comp_neg (a:=(255:ℝ)) (b:=y) F
      rw[←he] at z;exact z.symm
    have R:2*π<speed*255:=by unfold speed;linarith[pi_lt_d6]
    have ar:255≤P-y:=by dsimp[P];linarith
    have tail:(∫u in (-y)..P-y,H u) ≤ 2*(∫u in Ioi (255:ℝ),F u):=by
      have h1:=hle (-y) (-255) (by linarith);rw[left] at h1
      have h2:=hle 255 (P-y) ar
      have a:=tail_crop R lo;have b':=tail_crop R ar
      have s:=intervalIntegral.integral_add_adjacent_intervals (ch.intervalIntegrable (μ:=volume) (-y) (-255)) (ch.intervalIntegrable (μ:=volume) (-255) 255)
      have t:=intervalIntegral.integral_add_adjacent_intervals (ch.intervalIntegrable (μ:=volume) (-y) 255) (ch.intervalIntegrable (μ:=volume) 255 (P-y))
      change _≤∫u in Ioi (255:ℝ),F u at a b';linarith only[h1,h2,a,b',inner,s,t]
    have tailN:2*(∫u in Ioi (255:ℝ),F u)≤upperTail π 1 255:=by
      have z: (∫u in Ioi (255:ℝ),F u)=∫u in Ioi (255:ℝ),u^1*(K u)^2:=by
        apply setIntegral_congr_fun measurableSet_Ioi;intro u hu;dsimp[F,f];change 255<u at hu;rw[abs_of_pos (by linarith :0<u),pow_one]
      rw[z];exact (moments_one_side 1 (by decide) R).2
    have mass: (∫u in (-y)..P-y,cf0 u)≤weight L y:=by
      dsimp[cf0];rw[intervalIntegral.integral_const_mul,intervalIntegral.integral_of_le (by dsimp[P];linarith[pi_pos,mul_pos pi_pos lb])]
      have tot: (∫u in Ioc (-y) (P-y),f u)≤∫u,f u:=setIntegral_le_integral window_K_integrable (Filter.Eventually.of_forall (fun _=>sq_nonneg _))
      change _≤∫u,(K u)^2 at tot;rw[physical_unit_mass] at tot;exact mul_le_of_le_one_right wy tot
    rw[shift,rel,intervalIntegral.integral_add (c0.intervalIntegrable ..) (ch.intervalIntegrable ..)] at crop
    linarith only[crop,mass,tail,tailN,losses.2.2.2.1]
  · have rr:0≤∫z in P-b..b,q z:=by
      apply intervalIntegral.integral_nonneg (le_of_not_ge ord)
      intro x hx;have bl:b≤P:=bhi;dsimp[q];exact mul_nonneg (wpos _ ⟨by linarith[hx.1],by linarith[hx.2]⟩) (sq_nonneg _)
    change (∫z in b..P-b,q z)<_
    linarith only[wy,rr,intervalIntegral.integral_symm (μ:=volume) (f:=q) (a:=b) (b:=P-b)]
end
end SphericalDesigns.Construction.Window
