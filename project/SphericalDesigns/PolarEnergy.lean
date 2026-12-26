import SphericalDesigns.UniformPolar
namespace SphericalDesigns.Construction.PolarSampling
noncomputable section
open Set MeasureTheory Real

/-- Two polar Taylor remainders and an actual weighted integral on the
exterior give a global energy comparison with no unintegrated pointwise
assumptions about the middle of the profile. -/
theorem weighted_energy {L s C:ℝ}(p:ℕ)(f:ℝ→ℝ)(hf:Continuous f)(fp:∀y,0≤f y)
    (hL:1000≤L)(hs:0<s)(hs':s≤1000)(lb:0≤lowerWeight s)
    (c₀:0≤C)(hc:1≤(1-capRatio p s)*lowerWeight s*C)
    (polar:let E:ℝ:=∫y in 0..π*L,f y
           ∀x∈Icc 0 s, let bound:ℝ:=2*E/(π*(p.factorial:ℝ)^2)*x^(2*p)
                       f x≤bound ∧ f (π*L-x)≤bound):
    (∫y in 0..π*L,f y)≤C*∫y in 0..π*L,weight L y*f y:=by
  let T:=π*L
  let E:=∫y in 0..T,f y
  let w:=fun y=>weight L y*f y
  let B:=2*E/(π*(p.factorial:ℝ)^2)
  have lt:0<L:=by linarith
  have hT:2*s≤T:=by dsimp[T];nlinarith[pi_gt_three,mul_le_mul_of_nonneg_right pi_gt_three.le lt.le]
  have ep:0≤E:=intervalIntegral.integral_nonneg (by linarith) (fun x _=>fp x)
  have wf:Continuous w:=by dsimp[w,weight];fun_prop
  have wp:∀x∈Icc 0 T,0≤w x:=by
    intro x hx;apply mul_nonneg _ (fp x);apply mul_nonneg lt.le
    exact sin_nonneg_of_nonneg_of_le_pi (div_nonneg hx.1 lt.le) ((div_le_iff₀ lt).2 hx.2)
  have a:=single_cap p (B:=B) hs.le hf (fun x h=>(polar x h).1)
  have b:=single_cap p (B:=B) hs.le (hf.comp (continuous_const.sub continuous_id)) (fun x h=>(polar x h).2)
  change (∫x in 0..s,f (T-x))≤_ at b
  rw[intervalIntegral.integral_comp_sub_left,sub_zero] at b
  have fb:0<(p.factorial:ℝ):=by exact_mod_cast p.factorial_pos
  have np:(0:ℝ)<(2*p:ℕ)+1:=by positivity
  have pc:π≥157/50:=by linarith[pi_gt_d4]
  have B': B≤2*E/((157/50)*(p.factorial:ℝ)^2):=div_le_div_of_nonneg_left (by positivity)
      (by positivity) (by exact mul_le_mul_of_nonneg_right pc (sq_nonneg _))
  have sumCap :(∫y in 0..s,f y)+(∫y in T-s..T,f y)≤capRatio p s*E:=by
    calc _ ≤ 2*(B*s^(2*p+1)/((2*p:ℕ)+1)):=by linarith
         _ ≤ 2*((2*E/((157/50)*(p.factorial:ℝ)^2))*s^(2*p+1)/((2*p:ℕ)+1)):=by gcongr
         _ = _:=by unfold capRatio;field_simp [fb.ne',np.ne'];ring
  have esplit (g:ℝ→ℝ)(hg:Continuous g):
      (∫y in 0..s,g y)+(∫y in s..T-s,g y)+(∫y in T-s..T,g y)=∫y in 0..T,g y:=by
    rw[intervalIntegral.integral_add_adjacent_intervals (hg.intervalIntegrable ..) (hg.intervalIntegrable ..),
      intervalIntegral.integral_add_adjacent_intervals (hg.intervalIntegrable ..) (hg.intervalIntegrable ..)]
  have wright : 0≤∫y in T-s..T,w y:=intervalIntegral.integral_nonneg (by linarith)
    (fun x hx=>wp x ⟨by linarith[hx.1],hx.2⟩)
  have wleft : 0≤∫y in 0..s,w y:=intervalIntegral.integral_nonneg hs.le (fun x hx=>wp x ⟨hx.1,by linarith[hx.2]⟩)
  have middle:lowerWeight s*(∫y in s..T-s,f y)≤∫y in s..T-s,w y:=by
    rw[←intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_mono_on (by linarith) ((continuous_const.mul hf).intervalIntegrable ..) (wf.intervalIntegrable ..)
    intro x hx;exact mul_le_mul_of_nonneg_right (middle_weight hL hs hs' hx.1 hx.2) (fp x)
  have mid:(1-capRatio p s)*E≤∫y in s..T-s,f y:=by
    have eq:=esplit f hf;change _=E at eq;linarith
  have dest:(1-capRatio p s)*E*lowerWeight s≤∫y in 0..T,w y:=by
    linarith [mul_le_mul_of_nonneg_left mid lb,esplit w wf]
  have out:=mul_le_mul_of_nonneg_right dest c₀
  have cmp:=mul_le_mul_of_nonneg_right hc ep
  change E≤C*∫y in 0..T,w y
  nlinarith
end
end SphericalDesigns.Construction.PolarSampling
