import SphericalDesigns.LatitudeParameterDerivative
import SphericalDesigns.LatitudeExteriorGrid
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex MeasureTheory BoxFFT
noncomputable section
set_option maxHeartbeats 2400000
def SW(s x:ℝ):ℂ:=W s (-(1/2))*W (-π+s) x
def Fw(s:ℝ)(k:ℤ):ℂ:=W s (-(1/2))*(tchar (ν k (-π+s))*bchar (ν k (-π+s)))
lemma sw_cont(s:ℝ):Continuous (SW s):=continuous_const.mul (w_cont _)
lemma sw_coeff(s:ℝ)(k:ℤ):Operator.physCoeff (SW s) k=Fw s k:=by
 unfold SW Fw;rw[physical_scale,factorization]
lemma sw_rep(s x:ℝ):SW s x=phiP x*W s (x-1/2):=by
 unfold SW W phiP;rw[←Complex.exp_add,←Complex.exp_add];congr 1;push_cast;ring
def scaledSum (z₀ z₁ z₂:ℂ)(s x:ℝ):ℂ:=z₀*SW 0 x+(z₁*SW s x+z₂*SW (-s) x)
lemma sum_coeff (z₀ z₁ z₂:ℂ)(s:ℝ)(k:ℤ):Operator.physCoeff (scaledSum z₀ z₁ z₂ s) k
 =z₀*Fw 0 k+(z₁*Fw s k+z₂*Fw (-s) k):=by
 unfold scaledSum;rw[physical_add k (continuous_const.mul (sw_cont _))
   ((continuous_const.mul (sw_cont _)).add (continuous_const.mul (sw_cont _))),
   physical_add k (continuous_const.mul (sw_cont _)) (continuous_const.mul (sw_cont _))]
 simp only[physical_scale,sw_coeff]
def triplet (r c:Bool)(s:ℝ):ℂ × ℂ × ℂ:=
 let d:ℂ:=Real.sin (s/2)
 let g:ℂ:=Real.cos (s/2)
 if r=c then (0,-I/(2*d),I/(2*d)) else if r then (-2*I*g/d,I/d,I/d) else (I*g/(2*d),I/(4*d),I/(4*d))
lemma sin_w(s x:ℝ):((Real.sin (s*(x-1/2)):ℝ):ℂ)= (-I/2)*W s (x-1/2)+(I/2)*W (-s) (x-1/2):=by
 rw[Complex.ofReal_sin];unfold Complex.sin W
 push_cast;rw[show (s:ℂ)*(x-1/2)*I=(s:ℂ)*I*(x-1/2) by ring];
 rw[show -((s:ℂ)*(x-1/2))*I= -(s:ℂ)*I*(x-1/2) by ring];ring
lemma cos_w(s x:ℝ):((Real.cos (s*(x-1/2)):ℝ):ℂ)= (1/2)*W s (x-1/2)+(1/2)*W (-s) (x-1/2):=by
 rw[Complex.ofReal_cos];unfold Complex.cos W
 push_cast;rw[show (s:ℂ)*(x-1/2)*I=(s:ℂ)*I*(x-1/2) by ring];
 rw[show -((s:ℂ)*(x-1/2))*I= -(s:ℂ)*I*(x-1/2) by ring];ring
theorem exterior_sw (r c:Bool)(s:ℝ)(h:Real.sin (s/2)≠0):
 exteriorActual r c s=scaledSum (triplet r c s).1 (triplet r c s).2.1 (triplet r c s).2.2 s:=by
 funext x;rw[external_atom _ _ _ _ h];unfold scaledSum;rw[sw_rep,sw_rep,sw_rep]
 have w0:W 0 (x-1/2)=1:=by simp[W]
 rw[w0,mul_one]
 cases r <;>cases c <;>
   simp only[triplet,parityI,atom,ite_true,ite_false,Bool.false_eq_true,reduceCtorEq] <;>
   simp only[Complex.ofReal_div,Complex.ofReal_mul,Complex.ofReal_add,Complex.ofReal_sub,Complex.ofReal_ofNat,sin_w,cos_w] <;>ring
/-- Exact continuous Fourier representation, valid at every signed frequency.
All 3 wave terms include their own shift and Beta probability characteristic. -/
theorem exterior_fourier(r c:Bool)(s:ℝ)(k:ℤ)(h:Real.sin (s/2)≠0):
 Operator.physCoeff (exteriorActual r c s) k=
 (triplet r c s).1*Fw 0 k+((triplet r c s).2.1*Fw s k+(triplet r c s).2.2*Fw (-s) k):=by
 rw[exterior_sw r c s h,sum_coeff]
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
