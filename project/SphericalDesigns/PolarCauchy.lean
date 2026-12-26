import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Tactic
namespace SphericalDesigns.Construction.PolarSinc
open Complex Metric Set MeasureTheory Real
open scoped NNReal
noncomputable section
set_option maxHeartbeats 900000
theorem cauchy_half_bound (f:ℂ→ℂ)(t:ℂ)(M:ℝ)
 (hd:DifferentiableOn ℂ f (closedBall t (1/2)))
 (hM:∀z∈closedBall t (1/2),‖f z‖≤M)(n:ℕ):
 ‖iteratedDeriv n f t‖≤(n.factorial:ℝ)*M*2^n:=by
 let R:ℝ≥0:=1/2
 have rpos:0<R:=by norm_num[R]
 have he:(R:ℝ)=1/2:=by norm_num[R]
 have hd':DifferentiableOn ℂ f (closedBall t R):=by rwa[he]
 have hp:=hd'.hasFPowerSeriesOnBall rpos
 have cts:Continuous (fun x:ℝ=>‖f (circleMap t R x)‖):=by
   apply Continuous.norm
   exact hd'.continuousOn.comp_continuous (continuous_circleMap _ _) (fun x=>sphere_subset_closedBall (circleMap_mem_sphere _ R.coe_nonneg _))
 have integ:=intervalIntegral.integral_mono_on (μ:=volume) Real.two_pi_pos.le (cts.intervalIntegrable ..)
   (g:=fun _:ℝ=>M) (continuous_const.intervalIntegrable ..) (fun x _=> hM _ (by rw[←he];exact sphere_subset_closedBall (circleMap_mem_sphere _ R.coe_nonneg _)))
 simp only[intervalIntegral.integral_const,sub_zero,smul_eq_mul] at integ
 have small:=norm_cauchyPowerSeries_le f t (R:ℝ) n
 have fac:(2*Real.pi)⁻¹*(∫x in (0:ℝ)..2*Real.pi,‖f (circleMap t (R:ℝ) x)‖)≤M:=by
   calc _ ≤ (2*Real.pi)⁻¹*((2*Real.pi)*M):=mul_le_mul_of_nonneg_left integ (by positivity)
        _ = _:=by field_simp
 have value:‖(cauchyPowerSeries f t R n) (fun _:Fin n=>(1:ℂ))‖≤‖cauchyPowerSeries f t R n‖:=by
   simpa using (cauchyPowerSeries f t R n).le_opNorm (fun _:Fin n=>(1:ℂ))
 have der:=hp.factorial_smul 1 n
 rw[iteratedDeriv_eq_iteratedFDeriv,←der,nsmul_eq_mul,norm_mul,Complex.norm_natCast]
 have poly:=value.trans (small.trans (mul_le_mul_of_nonneg_right fac (by positivity)))
 rw[he] at poly
 norm_num only[abs_of_pos (by norm_num:(0:ℝ)<1/2),inv_div,div_one] at poly
 simpa only[mul_assoc] using mul_le_mul_of_nonneg_left poly (Nat.cast_nonneg (α:=ℝ) n.factorial)
#print axioms cauchy_half_bound
end
end SphericalDesigns.Construction.PolarSinc
