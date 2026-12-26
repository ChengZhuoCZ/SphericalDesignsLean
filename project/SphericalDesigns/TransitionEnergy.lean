import SphericalDesigns.TransitionGlobalConstants
import SphericalDesigns.TransitionGeometry
import SphericalDesigns.PolarEnergy
namespace SphericalDesigns.Construction.Transition
noncomputable section
open Set Real MeasureTheory
open PolarSampling (weight)
set_option maxRecDepth 10000
private lemma energy_inputs (i:Fin 4): 0<poleS i ∧ poleS i≤60 ∧ beta i<1 ∧ 0<weight0 i:=by
  fin_cases i <;> decide +kernel

/-- A common pole cutoff is the smaller of the equator and the inner radius.
Clipping is essential when the two caps overlap. -/
def polarLimit (L:ℝ)(i:Fin 4):ℝ:=min (π*L/2) ((τ (g1 i):ℝ)/(inflation:ℝ))
private lemma g1rad (i:Fin 4): 1340≤τ (g1 i):=by fin_cases i <;> decide +kernel

lemma reflected_weight {L k y:ℝ}(lp:0<L)(kp:0≤k)(h:k≤y)(h':y≤π*L-k):
    L*sin (k/L)≤weight L y:=by
  apply mul_le_mul_of_nonneg_left _ lp.le
  by_cases a:y/L≤π/2
  · exact sin_le_sin_of_le_of_le_pi_div_two (by nlinarith[div_nonneg kp lp.le,pi_pos]) a (div_le_div_of_nonneg_right h lp.le)
  · rw[←sin_pi_sub (y/L)]
    have b:k/L≤π-y/L:=by rw[le_sub_iff_add_le,←add_div,div_le_iff₀ lp];linarith
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith[div_nonneg kp lp.le,pi_pos]) (by linarith) b

theorem weight0_lower (i:Fin 4){L y:ℝ}(hl:950≤L)(h:(poleS i:ℝ)≤y)(h':y≤π*L-(poleS i:ℝ)):
    (weight0 i:ℝ)≤weight L y:=by
  let s:ℝ:=poleS i
  have sl:0<s:=by dsimp[s];exact_mod_cast (energy_inputs i).1
  have lp:0<L:=by linarith
  have r:=reflected_weight lp sl.le h h'
  have c:=Geom.sin_after_cubic (show 0≤s/L by positivity)
  have small:s/L≤s/950:=div_le_div_of_nonneg_left sl.le (by norm_num) hl
  have sq:=((sq_le_sq₀ (by positivity:0≤s/L) (by positivity:0≤s/950)).2 small)
  have b:L*(s/L-(s/L)^3/6)≤L*sin (s/L):=mul_le_mul_of_nonneg_left c lp.le
  have e:L*(s/L-(s/L)^3/6)=s*(1-(s/L)^2/6):=by field_simp <;> ring
  rw[e] at b
  change ((poleS i*(1-(poleS i/950)^2/6):ℚ):ℝ)≤_
  push_cast
  change s*(1-(s/950)^2/6)≤_
  nlinarith only[mul_le_mul_of_nonneg_left sq sl.le,b,r]

lemma central_weight (i:Fin 4){L y:ℝ}(hL:950≤L)(h:polarLimit L i<y)(h':y<π*L-polarLimit L i):
    800≤weight L y:=by
  let a:=polarLimit L i
  have lp:0<L:=by linarith
  have rg:1340≤(τ (g1 i):ℝ):=by exact_mod_cast (g1rad i)
  have low:1300≤a:=by
    dsimp[a,polarLimit]; apply le_min
    · nlinarith [mul_le_mul_of_nonneg_right pi_gt_three.le lp.le]
    · norm_num[inflation];linarith
  have atmost:a/L≤π/2:=by
    rw[div_le_iff₀ lp]
    exact (min_le_left ..).trans_eq (by ring)
  have f := Real.mul_le_sin (div_nonneg (show 0≤a by linarith) lp.le) atmost
  have z:=mul_le_mul_of_nonneg_left f lp.le
  have d:L*(2/π*(a/L))=2*a/π:=by field_simp
  rw[d] at z
  have p:800≤2*a/π:=by apply (le_div_iff₀ pi_pos).2;linarith[pi_lt_d6]
  exact (p.trans z).trans (reflected_weight lp (by linarith) h.le h'.le)

private lemma beta_cap_sum (i:Fin 4){L:ℝ}(lp:0<L)(f:ℝ→ℝ)(hf:Continuous f)(fp:∀y,0≤f y)
   (polar:let E:=∫y in 0..π*L,f y
          ∀x∈Icc 0 (poleS i:ℝ), let b:=2*E/(π*((poleOrd i).factorial:ℝ)^2)*x^(2*poleOrd i)
                                f x≤b ∧ f (π*L-x)≤b):
   (∫y in 0..(poleS i:ℝ),f y)+(∫y in (π*L-(poleS i:ℝ))..(π*L),f y)≤
   (beta i:ℝ)*(∫y in 0..π*L,f y):=by
  let s:ℝ:=poleS i;let p:=poleOrd i;let T:=π*L;let E:=∫y in 0..T,f y;let B:=2*E/(π*(p.factorial:ℝ)^2)
  have sp:0<s:=by dsimp[s];exact_mod_cast (energy_inputs i).1
  have ep:0≤E:=intervalIntegral.integral_nonneg (by dsimp[T];positivity) (fun x _=>fp x)
  have fp':(0:ℝ)<p.factorial:=by exact_mod_cast p.factorial_pos
  have bp:0≤B:=by dsimp[B]; positivity
  have bound (x:ℝ)(hx:x∈Icc 0 s): B*x^(2*p)≤B*s^(2*p):=mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hx.1 hx.2 _) bp
  have first:(∫x in 0..s,f x)≤s*(B*s^(2*p)):=by
    have u:=intervalIntegral.integral_mono_on (μ:=volume) sp.le (hf.intervalIntegrable ..)
      (continuous_const.intervalIntegrable ..) (fun x hx=>(polar x hx).1.trans (bound x hx))
    simpa only[intervalIntegral.integral_const,sub_zero,smul_eq_mul] using u
  have last:(∫x in T-s..T,f x)≤s*(B*s^(2*p)):=by
    have u:=intervalIntegral.integral_mono_on (μ:=volume) sp.le ((hf.comp (continuous_const.sub continuous_id)).intervalIntegrable ..)
      (continuous_const.intervalIntegrable ..) (fun x hx=>(polar x hx).2.trans (bound x hx))
    change (∫x in 0..s, f (T-x))≤_ at u
    rw[intervalIntegral.integral_comp_sub_left,sub_zero] at u
    simpa only[intervalIntegral.integral_const,sub_zero,smul_eq_mul] using u
  have pi0:(piLo:ℝ)≤π:=by norm_num[piLo];linarith[pi_gt_d6]
  have g:B≤2*E/((piLo:ℝ)*(p.factorial:ℝ)^2):=div_le_div_of_nonneg_left (by positivity)
    (mul_pos (by norm_num [piLo]) (sq_pos_of_pos fp')) (mul_le_mul_of_nonneg_right pi0 (sq_nonneg _))
  have hj:=mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right g (pow_nonneg sp.le (2*p))) sp.le
  change _ ≤ (beta i:ℝ)*E
  calc _≤2*(s*(B*s^(2*p))):=by linarith
       _≤2*(s*((2*E/((piLo:ℝ)*(p.factorial:ℝ)^2))*s^(2*p))):=by linarith
       _=_:=by
         unfold beta;push_cast;change _=4*s/(piLo:ℝ)*(s^p/(p.factorial:ℝ))^2*E
         rw[Nat.mul_comm 2 p,pow_mul]
         ring

/-- The energy split is the actual weighted pole-and-centre integral, rather
than a single global weight. This removes the scalar budget hypothesis from
the subsequent comparison. Only the physical band-limited Taylor bound on f
and its reflection is required; no estimate on f in the middle is assumed. -/
theorem actual_split_budget (i:Fin 4){L:ℝ}(hl:950≤L)(f:ℝ→ℝ)(hf:Continuous f)(fp:∀y,0≤f y)
   (polar:let E:=∫y in 0..π*L,f y
          ∀x∈Icc 0 (poleS i:ℝ), let b:=2*E/(π*((poleOrd i).factorial:ℝ)^2)*x^(2*poleOrd i)
                                f x≤b ∧ f (π*L-x)≤b):
    let a:=polarLimit L i;let T:=π*L;let w:=fun y=>weight L y*f y
    (∫y in 0..T,f y)≤(poleCost i:ℝ)*((∫y in 0..a,w y)+(∫y in T-a..T,w y))+
       (centralCost i:ℝ)*(∫y in a..T-a,w y):=by
  dsimp only
  let a:=polarLimit L i;let T:=π*L;let s:ℝ:=poleS i;let w:=fun y:ℝ=>weight L y*f y
  let E:=∫y in 0..T,f y
  let Dp:=(∫y in 0..a,w y)+(∫y in T-a..T,w y)
  let Dc:=∫y in a..T-a,w y
  let W:ℝ:=weight0 i;let b:ℝ:=beta i
  change E≤(poleCost i:ℝ)*Dp+(centralCost i:ℝ)*Dc
  have lp:0<L:=by linarith
  obtain ⟨sr,sr',br,wr⟩:=energy_inputs i
  have sp:0<s:=by dsimp[s];exact_mod_cast sr
  have su:s≤60:=by dsimp[s];exact_mod_cast sr'
  have bp:0<1-b:=by
    dsimp[b];have q:(beta i:ℝ)<1:=by exact_mod_cast br
    linarith
  have wp:0<W:=by dsimp[W];exact_mod_cast wr
  have al:s≤a:=by
    apply le_min
    · dsimp[T];nlinarith[mul_le_mul_of_nonneg_right pi_gt_three.le lp.le]
    · have rg:1340≤(τ (g1 i):ℝ):=by exact_mod_cast (g1rad i)
      norm_num[inflation];linarith
  have at':a≤T/2:=min_le_left .. 
  have at'':a≤T-a:=by linarith
  have wf:Continuous w:=by dsimp[w,weight];fun_prop
  have pos (x:ℝ)(hx: x∈Icc 0 T):0≤w x:=by
    dsimp[w,weight];apply mul_nonneg _ (fp x);apply mul_nonneg lp.le
    exact sin_nonneg_of_nonneg_of_le_pi (div_nonneg hx.1 lp.le) ((div_le_iff₀ lp).2 hx.2)
  have cap0:0≤∫y in 0..s,w y:=intervalIntegral.integral_nonneg sp.le (fun x hx=>pos x ⟨hx.1,by linarith[hx.2]⟩)
  have cap1:0≤∫y in T-s..T,w y:=intervalIntegral.integral_nonneg (by linarith) (fun x hx=>pos x ⟨by linarith[hx.1],hx.2⟩)
  have cf:=beta_cap_sum i lp f hf fp polar
  change (∫x in 0..s,f x)+(∫x in T-s..T,f x)≤b*E at cf
  have add (g:ℝ→ℝ)(cg:Continuous g)(x y z:ℝ):
      (∫u in x..y,g u)+(∫u in y..z,g u)=∫u in x..z,g u:=
     intervalIntegral.integral_add_adjacent_intervals (cg.intervalIntegrable ..) (cg.intervalIntegrable ..)
  have pol (x y:ℝ)(xy:x≤y)(hx:s≤x)(hy:y≤T-s):
      W*(∫u in x..y,f u)≤∫u in x..y,w u:=by
    rw[←intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_mono_on xy ((continuous_const.mul hf).intervalIntegrable ..) (wf.intervalIntegrable ..)
    intro u hu
    exact mul_le_mul_of_nonneg_right (weight0_lower i hl (hx.trans hu.1) (hu.2.trans hy)) (fp _)
  have p0:=pol s a al le_rfl (by linarith)
  have p1:=pol (T-a) (T-s) (by linarith) (by linarith) le_rfl
  have ps:W*((∫u in s..a,f u)+(∫u in T-a..T-s,f u))≤Dp:=by
    dsimp[Dp];linarith only[p0,p1,cap0,cap1,add w wf 0 s a,add w wf (T-a) (T-s) T]
  have c0:800*(∫u in a..T-a,f u)≤Dc:=by
    dsimp[Dc];rw[←intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_mono_on_of_le_Ioo at'' ((continuous_const.mul hf).intervalIntegrable ..) (wf.intervalIntegrable ..)
    intro u hu
    exact mul_le_mul_of_nonneg_right (central_weight i hl hu.1 hu.2) (fp _)
  have pdiv:(∫u in s..a,f u)+(∫u in T-a..T-s,f u)≤Dp/W:=(le_div_iff₀ wp).2 (by linarith only[ps])
  have cdiv:(∫u in a..T-a,f u)≤Dc/800:=by linarith only[c0]
  have sum:(1-b)*E≤Dp/W+Dc/800:=by
    let e:=add f hf 0 s a;let e':=add f hf 0 a (T-a)
    let e'':=add f hf 0 (T-a) (T-s);have end':(∫u in 0..T-s,f u)+(∫u in T-s..T,f u)=E:=add f hf 0 (T-s) T
    linarith only[cf,pdiv,cdiv,e,e',e'',end']
  have out:E≤(Dp/W+Dc/800)/(1-b):=(le_div_iff₀ bp).2 (by linarith only[sum])
  refine out.trans_eq ?_
  unfold poleCost centralCost;push_cast
  change _=1/((1-b)*W)*Dp+1/((1-b)*800)*Dc
  field_simp <;> ring
end
end SphericalDesigns.Construction.Transition
