import SphericalDesigns.WindTail.ScalarSwap
import SphericalDesigns.WindTail.WindowExchange
namespace SphericalDesigns.Construction.Window
open Real Set MeasureTheory Sampling MeridianFourier SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 800000
attribute [local fun_prop] K_continuous
lemma remaining_positive : 0<remaining (652/10000):=by
 have e:=Real.exp_bound_div_one_sub_of_interval (x:=1057/1000*(652/10000)) (by norm_num) (by norm_num)
 have c:Real.exp (1057/1000*(652/10000))-1≤8/100:=by norm_num at e;linarith only[e]
 have t:√2≤3/2:=by nlinarith[Real.sq_sqrt (by norm_num: (0:ℝ)≤2),Real.sqrt_nonneg 2]
 have lower:-(12/100:ℝ)≤remaining (652/10000):=by
  have h:√2*(Real.exp (1057/1000*(652/10000))-1)≤3/2*(8/100):=
    (mul_le_mul_of_nonneg_left c (Real.sqrt_nonneg 2)).trans (mul_le_mul_of_nonneg_right t (by norm_num))
  unfold remaining;linarith only[h,Real.sqrt_nonneg (1-Real.cos (661/1250:ℝ))]
 by_contra! bad
 have s:=displacement_thresholds.2
 nlinarith only[s,mul_nonneg (show 0≤remaining (652/10000)+12/100 by linarith only[lower]) (show 0≤12/100-remaining (652/10000) by linarith only[bad])]
lemma square_window_integrable (b:Bool)(L n:ℕ)(A:ℕ→ℝ)(z:ℝ):Integrable (fun y:ℝ=>(profile b L n A y)^2*(K (y-z))^2):=by
 let C:=∑j∈Finset.range n,|A j|
 have rc:Continuous (fun y=>(profile b L n A y)^2*(K (y-z))^2):=((cont_profile ..).pow 2).mul ((K_continuous.comp (continuous_id.sub continuous_const)).pow 2)
 apply ((window_K_integrable.comp_sub_right z).const_mul (C^2)).mono' rc.aestronglyMeasurable
 apply Filter.Eventually.of_forall;intro y;rw[Real.norm_of_nonneg (by positivity)]
 exact mul_le_mul_of_nonneg_right (by have H:=profile_bounded b L n A y;change _≤C at H;nlinarith only[sq_abs (profile b L n A y),mul_self_le_mul_self (abs_nonneg _) H]) (sq_nonneg _)
theorem integrated_stable {a:ℝ}(al:(661/1250:ℝ)≤a/2)(ah:a/2≤π/2)(τ:ℝ)(d:Grid→ℝ)
 (hd:∀i,|d i|≤652/10000)(b:Bool){L n:ℕ}(large:950≤(L:ℝ))(nL:n≤L)(A:ℕ→ℝ)
 (hs:Summable (fun i=>(profile b L n A (idealSite a τ i+d i))^2*weightedWindow L 550 (idealSite a τ i+d i))):
 (70/1000)*(98/100)*(∫y in (0:ℝ)..π*L,ramp (π*L) y*PolarSampling.weight L y*(profile b L n A y)^2)≤
 (π/a)*∑'i,(profile b L n A (idealSite a τ i+d i))^2*weightedWindow L 550 (idealSite a τ i+d i):=by
 let v:=fun i=>idealSite a τ i+d i
 let p:=fun y=>(profile b L n A y)^2
 let q:=fun z=>PolarSampling.weight L z
 let T:=π*L;let u:Set ℝ:=Ioc 550 (T-550);let s:Set ℝ:=Ioc 0 T
 let f:=fun z y=>q z*(p y*(K (y-z))^2)
 let h:=fun z=>∑'i,q z*p (v i)*(K (v i-z))^2
 have lp:0<(L:ℝ):=by linarith only[large]
 have ts:0≤T:=mul_nonneg pi_pos.le lp.le
 have ord:550≤T-550:=by dsimp[T];nlinarith only[large,mul_le_mul_of_nonneg_right pi_gt_three.le lp.le]
 have ap:0<a:=by linarith only[al]
 have pc:Continuous p:=(cont_profile ..).pow _
 have qc:Continuous q:=by dsimp[q,PolarSampling.weight];fun_prop
 have fc:Continuous (Function.uncurry f):=(qc.comp continuous_fst).mul ((pc.comp continuous_snd).mul ((K_continuous.comp (continuous_snd.sub continuous_fst)).pow 2))
 have ic:Integrable (Function.uncurry f) ((volume.restrict u).prod (volume.restrict s)):=by
   rw[Measure.prod_restrict];apply (fc.continuousOn.integrableOn_compact (μ:=volume.prod volume) (isCompact_Icc.prod isCompact_Icc)).mono_set
   exact Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
 have ex:=integral_window_series lp (b:=550) (by norm_num) ord v (fun i=>p (v i)) (fun _=>sq_nonneg _) hs
 have point(z:ℝ)(hz:z∈u):70/1000*(∫y in s,f z y)≤π/a*h z:=by
   have q0:0≤q z:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (by linarith only[hz.1]) lp.le) ((div_le_iff₀ lp).mpr (by linarith only[hz.2])))
   let k:=fun y=>p y*(K (y-z))^2
   have crop:(∫y in s,k y)≤∫y,k y:=setIntegral_le_integral (square_window_integrable b L n A z) (Filter.Eventually.of_forall (fun _=>mul_nonneg (sq_nonneg _) (sq_nonneg _)))
   have ss:=true_sample_stability al ah (by norm_num:0≤(652/10000:ℝ)) remaining_positive.le τ d hd b (by exact_mod_cast (show (0:ℝ)<L from lp)) nL A z
   have e:(∫y in s,f z y)=q z*(∫y in s,k y):=integral_const_mul ..
   have hh:h z=q z*∑'i,k (v i):=by dsimp only[h,k];rw[←tsum_mul_left];apply tsum_congr;intro i;ring
   have sl:(70/1000)*(∫y in s,k y)≤(π/a)*∑'i,k (v i):=
     ((mul_le_mul_of_nonneg_left crop (by norm_num)).trans (mul_le_mul_of_nonneg_right displacement_thresholds.2.le (integral_nonneg fun y=>mul_nonneg (sq_nonneg _) (sq_nonneg _)))).trans ss.2
   rw[e,hh];linear_combination mul_le_mul_of_nonneg_left sl q0
 have H:=integral_mono_ae (ic.integral_prod_left.const_mul (70/1000:ℝ)) (ex.1.const_mul (π/a)) ((ae_restrict_mem (μ:=volume) (s:=u) measurableSet_Ioc).mono point)
 simp only[integral_const_mul] at H
 have swap:=scalar_rectangle lp.le (b:=550) (by norm_num) ord p pc
 dsimp only[weightedWindow] at swap
 have E:(∫z in u,∫y in s,f z y)=∫y in (0:ℝ)..T,p y*weightedWindow L 550 y:=by
  change (∫z in Ioc 550 (T-550),∫y in Ioc 0 T,q z*(p y*(K (y-z))^2))=_
  simp_rw[integral_const_mul]
  rw[←intervalIntegral.integral_of_le ord]
  simp_rw[←intervalIntegral.integral_of_le ts]
  exact scalar_rectangle lp.le (by norm_num) ord p pc
 have Eh:(∫z in u,h z)=∑'i,p (v i)*weightedWindow L 550 (v i):=by
  rw[←intervalIntegral.integral_of_le ord] at *;exact ex.2
 change 70/1000*(∫z in u,∫y in s,f z y)≤π/a*(∫z in u,h z) at H
 rw[E,Eh] at H
 have R:Continuous (ramp T):=by unfold ramp;fun_prop
 have icR:IntervalIntegrable (fun y=>98/100*(ramp T y*q y*p y)) volume 0 T:=(continuous_const.mul ((R.mul qc).mul pc)).intervalIntegrable ..
 have iWE:IntegrableOn (fun y=>p y*weightedWindow L 550 y) s:=by
  apply ic.integral_prod_right.congr
  exact Filter.Eventually.of_forall (fun y=>by dsimp only[f];rw[weightedWindow,intervalIntegral.integral_of_le ord,←integral_const_mul];apply integral_congr_ae;exact Filter.Eventually.of_forall (fun z=>by dsimp[q];ring))
 have I:=intervalIntegral.integral_mono_on ts icR ((intervalIntegrable_iff_integrableOn_Ioc_of_le ts).mpr iWE)
    (fun y hy=>by have z:=mul_le_mul_of_nonneg_right (physical_ramp_bound large hy) (sq_nonneg (profile b L n A y));change 98/100*(ramp T y*q y*p y)≤p y*weightedWindow L 550 y;dsimp only[p,q,T] at *;linarith only[z])
 rw[intervalIntegral.integral_const_mul] at I
 exact (by convert (mul_le_mul_of_nonneg_left I (by norm_num:0≤(70/1000:ℝ))).trans H using 1 <;>ring)
#print axioms integrated_stable
end
end SphericalDesigns.Construction.Window
