import SphericalDesigns.PolarDefectGrid
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real
noncomputable section
set_option maxHeartbeats 700000
lemma sin_cubic_lower (s:ℝ)(h:0≤s):s-s^3/6≤Real.sin s:=by
 let f:ℝ→ℝ:=fun y=>Real.sin y-y+y^3/6
 have hd(y:ℝ):HasDerivAt f (Real.cos y-1+3*y^2/6) y:=by
   dsimp[f];convert ((Real.hasDerivAt_sin y).sub (hasDerivAt_id y)).add (((hasDerivAt_id y).pow 3).div_const 6) using 1 <;> norm_num <;>ring
 have mon:Monotone f:=monotone_of_deriv_nonneg (fun y=>(hd y).differentiableAt)
   (fun y=>by rw[(hd y).deriv];linarith only[Real.one_sub_sq_div_two_le_cos (x:=y)])
 have h0:=mon h;dsimp[f] at h0;norm_num at h0;linarith
theorem xStar_uniform {L H:ℝ}(lo:950≤L)(hp:0<H)(hu:H≤149/100):
 0<xStar L H (1/L) ∧ xStar L H (1/L)<3/2:=by
 let e:=1/L
 have lp:0<L:=by linarith
 have ep:0<e:=one_div_pos.mpr lp
 have eu:e≤1/950:=one_div_le_one_div_of_le (by norm_num) lo
 let d:=Real.cos (e/2)
 have c0:1-e^2/8≤d:=by dsimp[d];nlinarith only[Real.one_sub_sq_div_two_le_cos (x:=e/2)]
 have d0:99/100≤d:=by nlinarith only[c0,eu,mul_nonneg (sub_nonneg.mpr eu) (show 0≤1/950+e by positivity)]
 have dp:0<d:=by linarith
 have d1:d≤1:=Real.cos_le_one _
 have he:0<H*e:=mul_pos hp ep
 have spin:=Real.sin_lt he
 have num:0<1/d-Real.sin (H*e)/(H*e):=by
   have h:1≤1/d:=(le_div_iff₀ dp).mpr (by linarith)
   have s:Real.sin (H*e)/(H*e)<1:=(div_lt_one he).mpr spin
   linarith
 have one_sec:1/d-1≤e^2*(25/198):=by
   rw[div_sub_one dp.ne',div_le_iff₀ dp]
   nlinarith only[c0,mul_nonneg (sq_nonneg e) (sub_nonneg.mpr d0)]
 have two_sin:1-Real.sin (H*e)/(H*e)≤H^2*e^2/6:=by
   rw[one_sub_div he.ne',div_le_iff₀ he]
   nlinarith only[sin_cubic_lower (H*e) he.le]
 have eq:xStar L H e=2*H/e^2*(1/d-Real.sin (H*e)/(H*e)):=by
   dsimp[xStar,cPrime,d,e];field_simp <;>ring
 have eu2:0<e^2:=sq_pos_of_pos ep
 rw[eq]
 refine ⟨mul_pos (by positivity) num,?_⟩
 have both:1/d-Real.sin (H*e)/(H*e)≤e^2*(25/198+H^2/6):=by nlinarith only[one_sec,two_sin]
 have b:=mul_le_mul_of_nonneg_left both (show 0≤2*H/e^2 by positivity)
 have s1:(2*H/e^2)*(e^2*(25/198+H^2/6))=2*H*(25/198+H^2/6):=by field_simp
 rw[s1] at b
 refine b.trans_lt ((show 2*H*(25/198+H^2/6)≤2*(149/100)*(25/198+(149/100)^2/6) by gcongr).trans_lt (by norm_num))
#print axioms xStar_uniform
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
