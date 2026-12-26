import SphericalDesigns.WindTail.PhysicalSampling
import SphericalDesigns.WindTail.OriginalIntegral
import SphericalDesigns.IntegratedWindowUpper
import Mathlib.MeasureTheory.Integral.Prod
namespace SphericalDesigns.Construction.Window
open Real Set MeasureTheory PolarSampling SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 600000
attribute [local fun_prop] K_continuous
lemma physical_ramp_bound {L y:ℝ} (hl:950≤L) (hy:y∈Icc (0:ℝ) (π*L)):
  98/100*ramp (π*L) y*weight L y≤weightedWindow L 550 y:=by
 have lp:0<L:=by linarith
 have w(z:ℝ)(h:z∈Icc (0:ℝ) (π*L)):0≤weight L z:=mul_nonneg lp.le
   (sin_nonneg_of_nonneg_of_le_pi (div_nonneg h.1 lp.le) ((div_le_iff₀ lp).mpr h.2))
 have big:550≤π*L-550:=by nlinarith only[hl,mul_le_mul_of_nonneg_right pi_gt_three.le lp.le]
 have pos:0≤weightedWindow L 550 y:=intervalIntegral.integral_nonneg big (fun z hz=>mul_nonneg (w _ ⟨by linarith[hz.1],by linarith[hz.2]⟩) (sq_nonneg _))
 have r1:ramp (π*L) y≤1:=max_le (by norm_num) (min_le_left ..)
 by_cases rp:ramp (π*L) y≤0
 · exact (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (by norm_num) rp) (w _ hy)).trans pos
 have hmin:680<min y (π*L-y):=by
   by_contra! bad
   apply rp;exact max_le le_rfl ((min_le_right ..).trans (by linarith))
 have e:=integrated_weight_inner (y:=y) (b:=550) hl (by norm_num) (by linarith only[(lt_min_iff.mp hmin).1]) (by linarith only[(lt_min_iff.mp hmin).2])
 exact (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (by norm_num) r1) (w _ hy)).trans e
/-- Exact Fubini exchange on the true compact physical latitude × window-center rectangle. -/
lemma scalar_rectangle {L b:ℝ}(l:0≤L)(b0:0≤b)(ord:b≤π*L-b)(p:ℝ→ℝ)(pc:Continuous p):
 (∫z in b..π*L-b,(weight L z)*(∫y in (0:ℝ)..π*L,p y*(K (y-z))^2))=
 ∫y in (0:ℝ)..π*L,p y*weightedWindow L b y:=by
 let u:Set ℝ:=Ioc b (π*L-b)
 let v:Set ℝ:=Ioc 0 (π*L)
 let f:ℝ→ℝ→ℝ:=fun z y=>weight L z*(p y*(K (y-z))^2)
 have fc:Continuous (Function.uncurry f):=by
   change Continuous (fun a:ℝ×ℝ=>weight L a.1*(p a.2*(K (a.2-a.1))^2))
   dsimp[weight];fun_prop
 have ic:Integrable (Function.uncurry f) ((volume.restrict u).prod (volume.restrict v)):=by
   rw[Measure.prod_restrict];apply (fc.continuousOn.integrableOn_compact (μ:=volume.prod volume) (isCompact_Icc.prod isCompact_Icc)).mono_set
   exact Set.prod_mono Set.Ioc_subset_Icc_self Set.Ioc_subset_Icc_self
 have zero:0≤π*L:=mul_nonneg pi_pos.le l
 have swap:=integral_integral_swap ic
 dsimp[weightedWindow];simp_rw[intervalIntegral.integral_of_le ord,intervalIntegral.integral_of_le zero,←integral_const_mul]
 change (∫z in u, ∫y in v,f z y)=_
 refine swap.trans ?_
 apply setIntegral_congr_fun measurableSet_Ioc;intro y _
 apply setIntegral_congr_fun measurableSet_Ioc;intro z _;dsimp[f];ring
#print axioms physical_ramp_bound
#print axioms scalar_rectangle
end
end SphericalDesigns.Construction.Window
