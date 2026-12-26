import SphericalDesigns.LatitudeCharacteristicNonlinear
import Mathlib.MeasureTheory.Integral.Prod
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Set MeasureTheory Finset Filter
noncomputable section
set_option maxHeartbeats 2200000
lemma swap_rect {F:ℝ→ℝ→ℂ}(ct:Continuous (Function.uncurry F)){a b c d:ℝ}(ab:a≤b)(cd:c≤d):
 (∫x in a..b, ∫t in c..d,F x t)=∫t in c..d,∫x in a..b,F x t:=by
 have h:IntegrableOn (Function.uncurry F) (Icc a b ×ˢ Icc c d) ((volume:Measure ℝ).prod volume):=
  ct.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
 have h':Integrable (Function.uncurry F) ((volume.restrict (Ioc a b)).prod (volume.restrict (Ioc c d))):=by
  rw[Measure.prod_restrict];apply h.mono_set;intro x hx
  exact ⟨⟨hx.1.1.le,hx.1.2⟩,⟨hx.2.1.le,hx.2.2⟩⟩
 simp_rw[intervalIntegral.integral_of_le ab,intervalIntegral.integral_of_le cd]
 exact integral_integral_swap h'
def avgF(F:ℝ→ℝ→ℂ)(x:ℝ):ℂ:=∫t in (0:ℝ)..1,F t x
lemma phys_avg(k:ℤ){F:ℝ→ℝ→ℂ}(ct:Continuous (Function.uncurry F)):
 Operator.physCoeff (avgF F) k=∫t in (0:ℝ)..1,Operator.physCoeff (F t) k:=by
 let G:=fun x t:ℝ=>Operator.blendF (F t) x*phase (-k) x
 have ci(x:ℝ):Continuous (fun t=>F t x):=ct.comp (continuous_id.prodMk continuous_const)
 have gx:Continuous (Function.uncurry G):=by
  have c1:Continuous (fun q:ℝ×ℝ=>F q.2 q.1):=ct.comp (continuous_snd.prodMk continuous_fst)
  have c2:Continuous (fun q:ℝ×ℝ=>F q.2 (q.1+1)):=ct.comp (continuous_snd.prodMk (continuous_fst.add continuous_const))
  have bw:Continuous (fun p:ℝ×ℝ=>blend p.1):=blend_smooth.continuous.comp continuous_fst
  have ph:Continuous (fun p:ℝ×ℝ=>phase (-k) p.1):=(phase_cont _).comp continuous_fst
  unfold G Function.uncurry Operator.blendF;fun_prop
 unfold Operator.physCoeff Operator.coeff coef
 rw[←swap_rect gx (by norm_num : -(1/2:ℝ)≤1/2) zero_le_one]
 apply intervalIntegral.integral_congr;intro x _
 unfold G Operator.blendF avgF;dsimp only
 rw[intervalIntegral.integral_mul_const,
  intervalIntegral.integral_add ((continuous_const.mul (ci x)).intervalIntegrable ..) ((continuous_const.mul (ci (x+1))).intervalIntegrable ..),
  intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul]
def avgW(v z y w:ℝ)(k:ℤ):ℂ:=∫t in (0:ℝ)..1,
 W (2*π*t) (-y)*W v (-y)*W z (-w)*(tchar (ν k (2*π*t+v+z))*bchar (ν k (2*π*t+v+z)))
lemma w_freq(s t x:ℝ):W s x*W t x=W (s+t) x:=by
 unfold W;rw[←Complex.exp_add];congr 1;push_cast;ring
lemma tau_as_wave(y x:ℝ):tauFun (x-y)=avgF (fun t u=>W (2*π*t) (u-y)) x:=by
 have eq : (fun t:ℝ=>Complex.exp (((2*π*t*(x-y):ℝ):ℂ)*I)) = (fun t=>W (2*π*t) (x-y)) := by
  funext t;unfold W;congr 1;push_cast;ring
 exact congrArg (fun f:ℝ→ℂ=>∫t in (0:ℝ)..1,f t) eq
def tx(v z y w x:ℝ):ℂ:=tauFun (x-y)*W v (x-y)*W z (x-w)
lemma tx_coeff(v z y w:ℝ)(k:ℤ):Operator.physCoeff (tx v z y w) k=avgW v z y w k:=by
 let F:=fun t x:ℝ=>W (2*π*t) (x-y)*W v (x-y)*W z (x-w)
 have ct:Continuous (Function.uncurry F):=by unfold F Function.uncurry W;fun_prop
 have raw:tx v z y w=avgF F:=by
  funext x;unfold tx;rw[tau_as_wave];unfold F avgF
  rw[intervalIntegral.integral_mul_const,intervalIntegral.integral_mul_const]
 rw[raw,phys_avg k ct];unfold avgW;apply intervalIntegral.integral_congr;intro t _
 have rep:F t=fun x=> (W (2*π*t) (-y)*W v (-y)*W z (-w))*W (2*π*t+v+z) x:=by
  funext x;unfold F
  rw[show x-y=(-y)+x by ring,show x-w=(-w)+x by ring,w_add,w_add,w_add,←w_freq,←w_freq];ring
 dsimp only;rw[rep,physical_scale,factorization]
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
