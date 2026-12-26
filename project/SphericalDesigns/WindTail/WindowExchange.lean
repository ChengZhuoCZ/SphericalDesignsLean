import SphericalDesigns.WindTail.PhysicalSampling
import SphericalDesigns.IntegratedWindowUpper
import Mathlib.MeasureTheory.Integral.Prod
namespace SphericalDesigns.Construction.Window
open Real Set MeasureTheory Sampling PolarSampling
noncomputable section
set_option maxHeartbeats 550000
attribute [local fun_prop] K_continuous
lemma integral_window_series {ι:Type*}[Countable ι] {L b:ℝ}(l:0<L)(b0:0≤b)(ord:b≤π*L-b)
 (v:ι→ℝ)(c:ι→ℝ)(cp:∀i,0≤c i)(hs:Summable fun i=>c i*weightedWindow L b (v i)):
 let S:=fun z=>∑'i,weight L z*c i*(K (v i-z))^2
 IntegrableOn S (Ioc b (π*L-b)) ∧ (∫z in b..π*L-b,S z)=∑'i,c i*weightedWindow L b (v i):=by
 intro S
 let μ:Measure ℝ:=volume.restrict (Ioc b (π*L-b))
 let g:=fun (i:ι)(z:ℝ)=>weight L z*c i*(K (v i-z))^2
 have cc(i:ι):Continuous (g i):=by dsimp[g,weight];fun_prop (disch:=positivity)
 have ii(i:ι):Integrable (g i) μ:=by
   change IntegrableOn (g i) (Set.Ioc b (π*L-b)) volume
   exact ((cc i).integrableOn_Icc (μ:=volume) (a:=b) (b:=π*L-b)).mono_set Set.Ioc_subset_Icc_self
 have nn(i:ι):0≤ᵐ[μ] g i:=by
    filter_upwards[ae_restrict_mem (μ:=volume) measurableSet_Ioc] with z hz
    apply mul_nonneg _ (sq_nonneg _);apply mul_nonneg _ (cp i)
    exact mul_nonneg l.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (b0.trans hz.1.le) l.le) ((div_le_iff₀ l).2 (by linarith only[hz.2,b0])))
 have vv(i:ι):(∫z,g i z ∂μ)=c i*weightedWindow L b (v i):=by
   dsimp[weightedWindow];rw[intervalIntegral.integral_of_le ord,←integral_const_mul]
   apply integral_congr_ae;exact Filter.Eventually.of_forall (fun z=>by dsimp[g];ring)
 have bound(i:ι):(∫z,‖g i z‖ ∂μ)=c i*weightedWindow L b (v i):=by
   rw[←vv];apply integral_congr_ae;filter_upwards[nn i] with z h;exact Real.norm_of_nonneg h
 have sumN:Summable (fun i=>∫z,‖g i z‖ ∂μ):=hs.congr (fun i=>(bound i).symm)
 have tsumInt: (∑'i,∫z,g i z ∂μ)=∫z,(∑'i,g i z) ∂μ:=integral_tsum_of_summable_integral_norm ii sumN
 have iiS:Integrable (fun z=>∑'i,g i z) μ:=by
   by_cases all0:∀i, (∫z,g i z ∂μ)=0
   · have z0:∀ᵐ z ∂μ,∀i,g i z=0:=ae_all_iff.mpr (fun i=>(integral_eq_zero_iff_of_nonneg_ae (nn i) (ii i)).mp (all0 i))
     apply (integrable_zero _ _ _).congr;filter_upwards[z0] with z hz; simp[hz]
   · push_neg at all0;obtain ⟨i,ne⟩:=all0
     have ss:Summable (fun i=>∫z,g i z ∂μ):=hs.congr (fun j=>(vv j).symm)
     have pos:=ss.tsum_pos (fun j=>integral_nonneg_of_ae (nn j)) i (lt_of_le_of_ne (integral_nonneg_of_ae (nn i)) ne.symm)
     by_contra bad;rw[tsumInt,integral_undef bad] at pos;exact (lt_irrefl _ pos)
 refine ⟨iiS,?_⟩
 change (∫z in b..π*L-b, ∑'i,g i z)=_
 rw[intervalIntegral.integral_of_le ord]
 exact (integral_tsum_of_summable_integral_norm ii sumN).symm.trans (tsum_congr vv)
#print axioms integral_window_series
end
end SphericalDesigns.Construction.Window
