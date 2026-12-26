import SphericalDesigns.LatitudeCharacteristicExterior
import SphericalDesigns.LatitudeCharacteristicSeries
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Complex Real
noncomputable section
set_option maxHeartbeats 1400000
def H(s:ℝ)(k:ℤ):ℝ:=rc (ν k (-π+s))/(ν k (-π+s))
lemma pi_wave(s:ℝ):W (-π+s) 1= -W s 1:=by
 unfold W;push_cast;rw[show (-(π:ℂ)+s)*I*1= -(π*I)+(s:ℂ)*I by ring,Complex.exp_add,Complex.exp_neg,Complex.exp_pi_mul_I];ring
lemma conjugate_w(s:ℝ):W s (-(1/2))*(W s 1+1)=2*(Real.cos (s/2):ℂ):=by
 rw[mul_add,←w_add,mul_one];rw[show (-(1/2:ℝ))+1=1/2 by ring]
 unfold W;rw[Complex.ofReal_cos];unfold Complex.cos;push_cast
 rw[show (s:ℂ)*I*(1/2)=(s/2:ℂ)*I by ring,show (s:ℂ)*I*-(1/2)= -((s:ℂ)/2)*I by ring];ring
lemma fw_real(s:ℝ)(k:ℤ)(nz:ν k (-π+s)≠0):Fw s k=2*I*(Real.cos (s/2):ℂ)*(H s k:ℂ):=by
 let v:=ν k (-π+s)
 have nv:(v:ℂ)≠0:=Complex.ofReal_ne_zero.mpr nz
 have e:=tchar_exact v
 have wk: W v 1= -W s 1:=(periodic_amplitude k (-π+s)).trans (pi_wave s)
 rw[wk] at e
 have z:=congrArg (fun c:ℂ=>W s (-(1/2))*c) e
 dsimp only at z;rw[show -W s 1-1= -(W s 1+1) by ring,mul_neg,conjugate_w] at z
 unfold Fw H
 rw[real_characteristic,Complex.ofReal_div]
 change W s (-(1/2))*(tchar v*(rc v:ℂ))=2*I*(Real.cos (s/2):ℂ)*((rc v:ℂ)/v)
 field_simp [nv]
 linear_combination (norm:= (ring_nf; simp only[Complex.I_sq];ring)) -(rc v:ℂ)*I*z
lemma nores (s:ℝ)(k:ℤ)(hs:|s|<π):ν k (-π+s)≠0:=by
 have b:=abs_lt.mp hs
 rcases le_or_gt (0:ℤ) k with h|h
 · have h0:(0:ℝ)≤k:=by exact_mod_cast h
   have p:0≤2*π*(k:ℝ):=by positivity
   unfold ν;linarith
 · have h1:(k:ℝ)≤-1:=by exact_mod_cast (show k≤-1 by omega)
   have p:=mul_le_mul_of_nonneg_left h1 (show 0≤2*π by positivity)
   unfold ν;linarith
def coefficient(r c:Bool)(a:ℝ)(k:ℤ):ℝ:=
 let q:=Real.cos (a/2)/Real.sin (a/2)
 if r=c then q*(H a k-H (-a) k)
 else if r then -2*q*(H a k+H (-a) k-2*H 0 k)
 else -(q/2)*(H a k+H (-a) k+2*H 0 k)
theorem physical_scalar (r c:Bool){a:ℝ}(pa:0<a)(ap:a<π)(k:ℤ):
 Operator.physCoeff (exteriorActual r c a) k=(coefficient r c a k:ℂ):=by
 have da:0<Real.sin (a/2):=Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith[pi_pos])
 have aa:|a|<π:=by rwa[abs_of_pos pa]
 rw[exterior_fourier r c a k da.ne',fw_real 0 k (nores _ _ (by simpa using pi_pos)),
  fw_real a k (nores _ _ aa),fw_real (-a) k (nores _ _ (by simpa using aa))]
 have iSq:=Complex.I_mul_I
 cases r <;> cases c <;> simp only[coefficient,triplet,ite_true,ite_false,Bool.false_eq_true,Bool.true_eq_false,
  zero_div,Real.cos_zero,neg_div,Real.cos_neg,Complex.ofReal_div,Complex.ofReal_mul,Complex.ofReal_sub,
  Complex.ofReal_add,Complex.ofReal_neg,Complex.ofReal_one,Complex.ofReal_ofNat] <;>
  ring_nf <;>try simp only[Complex.I_sq,I_mul_I]
 all_goals ring
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
