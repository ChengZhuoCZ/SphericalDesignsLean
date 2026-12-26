import SphericalDesigns.PolarRemovable
import Mathlib.Analysis.Complex.ExponentialBounds
namespace SphericalDesigns.Construction.PolarSinc
open Complex
noncomputable section
set_option maxHeartbeats 1300000
lemma cos_exp_upper(z:ℂ):‖Complex.cos z‖≤Real.exp ‖z‖:=by
 unfold Complex.cos;rw[norm_div,Complex.norm_ofNat]
 have p:=Complex.norm_exp_le_exp_norm (z*I);have q:=Complex.norm_exp_le_exp_norm (-z*I)
 simp only[norm_mul,Complex.norm_I,mul_one,norm_neg] at p q
 linarith only[p,q,norm_add_le (Complex.exp (z*I)) (Complex.exp (-z*I))]
lemma bExt_estimate(H e X:ℝ)(u:ℂ)(H0:7/5≤H)(H1:H≤149/100)(e0:0<e)
 (e1:e≤1/950)(d0:99/100≤Real.cos (e/2))(x1:|X|≤3/2)(u1:‖u‖≤9/5):
 ‖bExt H e X u‖<8:=by
 have hn:0<H:=by linarith
 have dn:0<Real.cos (e/2):=by linarith
 have pcs:Complex.cos ((e:ℂ)/2)=(Real.cos (e/2):ℂ):=by push_cast;rfl
 have ep:‖(H:ℂ)*(u+e)‖≤27/10:=by
   rw[norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hn]
   have k:=norm_add_le u (e:ℂ);rw[Complex.norm_real,Real.norm_eq_abs,abs_of_pos e0] at k
   calc H*‖u+e‖≤(149/100)*(9/5+1/950):=mul_le_mul H1 (by linarith) (norm_nonneg _) (by norm_num)
        _ ≤ _:=by norm_num
 have em:‖(H:ℂ)*(u-e)‖≤27/10:=by
   rw[norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hn]
   have k:=norm_sub_le u (e:ℂ);rw[Complex.norm_real,Real.norm_eq_abs,abs_of_pos e0] at k
   calc H*‖u-e‖≤(149/100)*(9/5+1/950):=mul_le_mul H1 (by linarith) (norm_nonneg _) (by norm_num)
        _ ≤ _:=by norm_num
 have lp:=phi_lipschitz _ _ ep em
 rw[show (H:ℂ)*(u+e)-(H:ℂ)*(u-e)=((2*H*e:ℝ):ℂ) by push_cast;ring,
    Complex.norm_real,Real.norm_eq_abs,abs_of_pos (by positivity)] at lp
 have h1:=norm_add_le (sincC ((H:ℂ)*(u+e)))⁻¹ (sincC ((H:ℂ)*(u-e)))⁻¹
 have r:=actual_disk _ ep;have s:=actual_disk _ em
 let P:=phiC ((H:ℂ)*(u+e))-phiC ((H:ℂ)*(u-e))
 let Q:=(sincC ((H:ℂ)*(u+e)))⁻¹+(sincC ((H:ℂ)*(u-e)))⁻¹
 change ‖P‖≤_ at lp;change ‖Q‖≤_ at h1
 have hb:‖Q‖≤14:=by linarith
 have a:‖(H:ℂ)*P/(4*(e:ℂ)*(Complex.cos ((e:ℂ)/2)))‖≤6:=by
   rw[pcs,norm_div,norm_mul,norm_mul,norm_mul,Complex.norm_ofNat,Complex.norm_real,Complex.norm_real,Complex.norm_real,
     Real.norm_eq_abs,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos hn,abs_of_pos e0,abs_of_pos dn,div_le_iff₀ (by positivity)]
   have h2:H*((26/5)*(2*H*e))≤(149/100)*((26/5)*(2*(149/100)*e)):=by gcongr
   have h3:=mul_le_mul_of_nonneg_left lp hn.le
   have h4:=mul_le_mul_of_nonneg_left d0 (show 0≤e by linarith)
   linarith
 have b:‖(X:ℂ)*Q/(8*(H:ℂ))‖≤15/8:=by
   rw[norm_div,norm_mul,norm_mul,Complex.norm_ofNat,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
    abs_of_pos hn,div_le_iff₀ (by positivity)]
   have p:=mul_le_mul x1 hb (norm_nonneg _) (by norm_num)
   linarith
 unfold bExt;change ‖(H:ℂ)*P/_-(X:ℂ)*Q/_‖<8
 exact (norm_sub_le _ _).trans_lt (by linarith)
#print axioms bExt_estimate
end
end SphericalDesigns.Construction.PolarSinc
