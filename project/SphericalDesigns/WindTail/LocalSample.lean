import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
namespace SphericalDesigns.Mask.Tail
open Real MeasureTheory Set
open scoped Interval
noncomputable section
set_option maxHeartbeats 650000
/-- Point evaluation on a unit interval, directly from the derivative of the
square, avoiding any compactness or selected mean-value point. -/
theorem point_unit {f d:ℝ→ℝ}(D:∀z,HasDerivAt f (d z) z)(dc:Continuous d)
 {a t:ℝ}(ht:t∈Icc a (a+1)):
 (f t)^2≤2*∫x in a..(a+1),((f x)^2+(d x)^2):=by
 let E:=fun x=>(f x)^2+(d x)^2
 let p:=fun x=>2*f x*d x
 have fc:Continuous f:=continuous_iff_continuousAt.mpr fun z=>(D z).continuousAt
 have ec:Continuous E:=by dsimp[E];fun_prop
 have pc:Continuous p:=by dsimp[p];fun_prop
 have e0(z):0≤E z:=by dsimp[E];positivity
 have pe(z):|p z|≤E z:=by
   apply abs_le.mpr;dsimp[p,E]
   exact ⟨by nlinarith only[sq_nonneg (f z+d z)],by nlinarith only[sq_nonneg (f z-d z)]⟩
 have incr(x y:ℝ)(ax:a≤x)(xy:x≤y)(yb:y≤a+1):
    |(f y)^2-(f x)^2|≤∫z in a..(a+1),E z:=by
   have ft:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=x) (b:=y) (f:=fun z=>(f z)^2) (f':=p)
      (fun z _=>by simpa[p,Pi.pow_apply] using (D z).pow 2) (pc.intervalIntegrable _ _)
   rw[←ft]
   apply (intervalIntegral.abs_integral_le_integral_abs xy).trans
   apply (intervalIntegral.integral_mono_on xy (pc.abs.intervalIntegrable _ _) (ec.intervalIntegrable _ _) (fun z _=>pe z)).trans
   exact intervalIntegral.integral_mono_interval ax xy yb (Filter.Eventually.of_forall e0) (ec.intervalIntegrable _ _)
 let B:=∫z in a..(a+1),E z
 have pnt(x)(hx:x∈Icc a (a+1)):(f t)^2≤(f x)^2+B:=by
   by_cases h:x≤t
   · have hp:=(abs_le.mp (incr x t hx.1 h ht.2)).2;dsimp[B];linarith only[hp]
   · have hp:=(abs_le.mp (incr t x ht.1 (le_of_lt (lt_of_not_ge h)) hx.2)).1;dsimp[B];linarith only[hp]
 have avg:=intervalIntegral.integral_mono_on (μ:=volume) (by linarith:a≤a+1)
    (f:=fun _=>(f t)^2) (g:=fun z=>(f z)^2+B) (continuous_const.intervalIntegrable _ _)
    (((fc.pow 2).add continuous_const).intervalIntegrable _ _) pnt
 have part: (∫z in a..(a+1),(f z)^2)≤B:=intervalIntegral.integral_mono_on (by linarith)
    ((fc.pow 2).intervalIntegrable _ _) (ec.intervalIntegrable _ _) (fun z _=>le_add_of_nonneg_right (sq_nonneg (d z)))
 rw[intervalIntegral.integral_const,intervalIntegral.integral_add ((fc.pow 2).intervalIntegrable _ _) (continuous_const.intervalIntegrable _ _), intervalIntegral.integral_const] at avg
 simp only[add_sub_cancel_left,smul_eq_mul,one_mul] at avg
 dsimp[B,E] at avg part
 linarith only[avg,part]
/-- Weighted source sample; the factor 1.01 is paid only after evaluating the
actual weight throughout the very same unit interval. -/
theorem weighted_unit {f d w:ℝ→ℝ}(D:∀z,HasDerivAt f (d z) z)(dc:Continuous d)(wc:Continuous w)
 {a t:ℝ}(ht:t∈Icc a (a+1))(w0:0≤w t)(ratio:∀z∈Icc a (a+1),w t≤(101/100)*w z):
 w t*(f t)^2≤(202/100)*∫z in a..(a+1),w z*((f z)^2+(d z)^2):=by
 have fc:Continuous f:=continuous_iff_continuousAt.mpr fun z=>(D z).continuousAt
 let e:=fun z=>(f z)^2+(d z)^2
 have ec:Continuous e:=by dsimp[e];fun_prop
 have h:=mul_le_mul_of_nonneg_left (point_unit D dc ht) w0
 have lhs:=intervalIntegral.integral_mono_on (μ:=volume) (by linarith:a≤a+1)
   ((continuous_const.mul ec).intervalIntegrable _ _) ((continuous_const.mul (wc.mul ec)).intervalIntegrable _ _)
   (fun z hz=>show w t*e z≤(101/100)*(w z*e z) from (mul_le_mul_of_nonneg_right (ratio z hz) (by dsimp[e];positivity)).trans_eq (mul_assoc ..))
 rw[intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul] at lhs
 dsimp[e] at lhs
 linarith only[lhs,h]
#print axioms weighted_unit
end
end SphericalDesigns.Mask.Tail
