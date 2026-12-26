import SphericalDesigns.WindTail.FiniteWindowLower
import SphericalDesigns.TransitionEnergy

/-! The two low-order windows of pp. 18–20. Integration is restricted to
the middle interval, so the bound also works at a clipped polar cutoff.
The case with an empty middle interval is treated separately. -/
namespace SphericalDesigns.Construction.Low
open Real Set MeasureTheory Sampling MeridianFourier SphericalDesigns.Mask.Tail Window
noncomputable section
set_option maxHeartbeats 1200000
attribute [local fun_prop] K_continuous

lemma small_positive : 0 ≤ remaining (26/1000) := by
  refine remaining_positive.le.trans ?_
  unfold remaining
  exact sub_le_sub_left (mul_le_mul_of_nonneg_left
    (sub_le_sub (Real.exp_le_exp.mpr (by norm_num)) le_rfl) (by positivity)) _

theorem integrated_center {a:ℝ}(al:(661/1250:ℝ)≤a/2)(ah:a/2≤π/2)(τ:ℝ)(d:Grid→ℝ)
 (hd:∀i,|d i|≤26/1000)(b:Bool){L n:ℕ}(large:950≤(L:ℝ))(nL:n≤L)(A:ℕ→ℝ)
 {c u₀:ℝ} (c0:0≤c) (cu:c+130≤u₀) (core:u₀≤π*L-u₀)
 (hs:Summable (fun i=>(profile b L n A (idealSite a τ i+d i))^2*weightedWindow L c (idealSite a τ i+d i))):
 (106/1000)*(98/100)*(∫y in (u₀:ℝ)..π*L-u₀,PolarSampling.weight L y*(profile b L n A y)^2)≤
 (π/a)*∑'i,(profile b L n A (idealSite a τ i+d i))^2*weightedWindow L c (idealSite a τ i+d i):=by
 let v:=fun i=>idealSite a τ i+d i
 let p:=fun y=>(profile b L n A y)^2
 let q:=fun z=>PolarSampling.weight L z
 let T:=π*L;let u:Set ℝ:=Ioc c (T-c);let s:Set ℝ:=Ioc 0 T
 let f:=fun z y=>q z*(p y*(K (y-z))^2)
 let h:=fun z=>∑'i,q z*p (v i)*(K (v i-z))^2
 have lp:0<(L:ℝ):=by linarith only[large]
 have ts:0≤T:=mul_nonneg pi_pos.le lp.le
 have ord:c≤T-c:=by dsimp[T];linarith only[cu,core]
 have ap:0<a:=by linarith only[al]
 have pc:Continuous p:=(cont_profile ..).pow _
 have qc:Continuous q:=by dsimp[q,PolarSampling.weight];fun_prop
 have fc:Continuous (Function.uncurry f):=(qc.comp continuous_fst).mul ((pc.comp continuous_snd).mul ((K_continuous.comp (continuous_snd.sub continuous_fst)).pow 2))
 have ic:Integrable (Function.uncurry f) ((volume.restrict u).prod (volume.restrict s)):=by
   rw[Measure.prod_restrict];apply (fc.continuousOn.integrableOn_compact (μ:=volume.prod volume) (isCompact_Icc.prod isCompact_Icc)).mono_set
   exact Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
 have ex:=integral_window_series lp (b:=c) c0 ord v (fun i=>p (v i)) (fun _=>sq_nonneg _) hs
 have point(z:ℝ)(hz:z∈u):106/1000*(∫y in s,f z y)≤π/a*h z:=by
   have q0:0≤q z:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (by linarith only[hz.1,c0]) lp.le) ((div_le_iff₀ lp).mpr (by linarith only[hz.2,c0])))
   let k:=fun y=>p y*(K (y-z))^2
   have crop:(∫y in s,k y)≤∫y,k y:=setIntegral_le_integral (square_window_integrable b L n A z) (Filter.Eventually.of_forall (fun _=>mul_nonneg (sq_nonneg _) (sq_nonneg _)))
   have ss:=true_sample_stability al ah (by norm_num:0≤(26/1000:ℝ)) small_positive τ d hd b (by exact_mod_cast (show (0:ℝ)<L from lp)) nL A z
   have e:(∫y in s,f z y)=q z*(∫y in s,k y):=integral_const_mul ..
   have hh:h z=q z*∑'i,k (v i):=by dsimp only[h,k];rw[←tsum_mul_left];apply tsum_congr;intro i;ring
   have sl:(106/1000)*(∫y in s,k y)≤(π/a)*∑'i,k (v i):=
     ((mul_le_mul_of_nonneg_left crop (by norm_num)).trans (mul_le_mul_of_nonneg_right displacement_thresholds.1.le (integral_nonneg fun y=>mul_nonneg (sq_nonneg _) (sq_nonneg _)))).trans ss.2
   rw[e,hh];linear_combination mul_le_mul_of_nonneg_left sl q0
 have H:=integral_mono_ae (ic.integral_prod_left.const_mul (106/1000:ℝ)) (ex.1.const_mul (π/a)) ((ae_restrict_mem (μ:=volume) (s:=u) measurableSet_Ioc).mono point)
 simp only[integral_const_mul] at H
 have swap:=scalar_rectangle lp.le (b:=c) c0 ord p pc
 dsimp only[weightedWindow] at swap
 have E:(∫z in u,∫y in s,f z y)=∫y in (0:ℝ)..T,p y*weightedWindow L c y:=by
  change (∫z in Ioc c (T-c),∫y in Ioc 0 T,q z*(p y*(K (y-z))^2))=_
  simp_rw[integral_const_mul]
  rw[←intervalIntegral.integral_of_le ord]
  simp_rw[←intervalIntegral.integral_of_le ts]
  exact scalar_rectangle lp.le c0 ord p pc
 have Eh:(∫z in u,h z)=∑'i,p (v i)*weightedWindow L c (v i):=by
  rw[←intervalIntegral.integral_of_le ord] at *;exact ex.2
 change 106/1000*(∫z in u,∫y in s,f z y)≤π/a*(∫z in u,h z) at H
 rw[E,Eh] at H
 have iWE:IntegrableOn (fun y=>p y*weightedWindow L c y) s:=by
  apply ic.integral_prod_right.congr
  exact Filter.Eventually.of_forall (fun y=>by dsimp only[f];rw[weightedWindow,intervalIntegral.integral_of_le ord,←integral_const_mul];apply integral_congr_ae;exact Filter.Eventually.of_forall (fun z=>by dsimp[q];ring))
 have u0:0≤u₀:=by linarith only[cu,c0]
 have cut:(∫y in u₀..T-u₀,p y*weightedWindow L c y) ≤ ∫y in (0:ℝ)..T,p y*weightedWindow L c y:=by
  apply intervalIntegral.integral_mono_interval u0 core (sub_le_self T u0) _
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le ts).mpr iWE)
  apply Filter.Eventually.of_forall
  intro y
  apply mul_nonneg (sq_nonneg _)
  apply intervalIntegral.integral_nonneg ord
  intro z hz
  exact mul_nonneg (mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi
    (div_nonneg (by linarith only[c0,hz.1]) lp.le)
    ((div_le_iff₀ lp).mpr (by linarith only[c0,hz.2])))) (sq_nonneg _)
 have icR: IntervalIntegrable (fun y=>98/100*(q y*p y)) volume u₀ (T-u₀) :=
   (continuous_const.mul (qc.mul pc)).intervalIntegrable ..
 have iw : IntegrableOn (fun y=>p y*weightedWindow L c y) (Ioc u₀ (T-u₀)) :=
   iWE.mono_set (Ioc_subset_Ioc u0 (sub_le_self T u0))
 have I:=intervalIntegral.integral_mono_on core icR ((intervalIntegrable_iff_integrableOn_Ioc_of_le core).mpr iw)
    (fun y hy=>by
      have z := mul_le_mul_of_nonneg_right
        (integrated_weight_inner (b:=c) (y:=y) large c0 (cu.trans hy.1)
          (by linarith only[hy.2,cu])) (sq_nonneg (profile b L n A y))
      change 98/100*(q y*p y)≤p y*weightedWindow L c y
      dsimp only[p,q,T] at *
      linarith only[z])
 rw[intervalIntegral.integral_const_mul] at I
 convert (mul_le_mul_of_nonneg_left (I.trans cut) (by norm_num:0≤(106/1000:ℝ))).trans H using 1 <;> ring

end
end SphericalDesigns.Construction.Low
