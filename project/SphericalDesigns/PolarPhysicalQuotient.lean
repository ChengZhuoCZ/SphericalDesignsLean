import SphericalDesigns.PolarCircleEstimate
import SphericalDesigns.PolarActualEquality
import SphericalDesigns.PolarXUniversal
namespace SphericalDesigns.Construction.PolarSinc
open Complex Metric Set
open Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 1250000
lemma phiC_odd(z:ℂ):phiC (-z)= -phiC z:=by simp[phiC,sincC_neg,div_neg]
theorem dExt_even(H e X z:ℂ):dExt H e X (-z)=dExt H e X z:=by
 have sa:-z+e= -(z-e):=by ring
 have sb:-z-e= -(z+e):=by ring
 simp only[dExt,aExt,bExt,sa,sb,neg_div,mul_neg,sincC_neg,phiC_odd,Complex.cos_neg];ring
lemma quotient_at_zero(H e X:ℂ)(dh:DifferentiableAt ℂ (dExt H e X) 0):quotient H e X 0=0:=by
 let f:=dExt H e X
 have hn:HasDerivAt (fun z:ℂ=> -z) (-1) 0:=by simpa using (hasDerivAt_id (0:ℂ)).neg
 have df:HasDerivAt f (deriv f 0) (-0):=by simpa using dh.hasDerivAt
 have comp:=df.comp 0 hn
 have even:(f ∘ fun z:ℂ=> -z)=f:=funext (dExt_even H e X)
 rw[even] at comp
 have eq:=comp.unique dh.hasDerivAt
 rw[quotient,dslope_same];change deriv f 0=0
 linear_combination -eq/2
lemma raw_zero {L H:ℝ}(pl:0<L)(ps:Real.sin (H*(1/L))≠0):rawD L H (1/L) 0=0:=by
 unfold rawD sfun cPrime;simp only[zero_div,Real.cos_zero,zero_mul,sub_zero,add_zero,zero_pow (by decide : 2≠0)]
 have ps':Real.sin (H*L⁻¹)≠0:=by simpa using ps
 field_simp[pl.ne',ps,ps'] <;> ring_nf <;> linear_combination 4*L^2*(mul_inv_cancel₀ ps')
lemma physical_zero {L H:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100):
 dExt H (1/L:ℝ) (xStar L H (1/L)) 0=0:=by
 let e:=1/L
 have pl:0<L:=by linarith
 have h0:0<H:=by linarith
 have ep:0<e:=one_div_pos.mpr pl
 have eu:e≤1/950:=one_div_le_one_div_of_le (by norm_num) lo
 have pos:0<H*e:=by positivity
 have small:H*e<Real.pi:=by
   have y:=mul_le_mul hu eu ep.le (by norm_num)
   linarith only[y,Real.pi_gt_three]
 have sinNZ:= (Real.sin_pos_of_pos_of_lt_pi pos small).ne'
 have dNZ:Real.cos (e/2)≠0:=(show 0<Real.cos (e/2) by linarith only[d0_real ep.le eu]).ne'
 have u:=actual_decomp L H e 0 h0.ne' ep.ne' dNZ (by simpa using ep.ne') (by simpa using neg_ne_zero.mpr ep.ne')
 have rz:=raw_zero pl sinNZ
 simpa only [e,Complex.ofReal_zero,rz] using u
theorem actual_physical_disk {L H:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100):
 let e:=1/L;let X:=xStar L H e
 (∀z:ℂ,‖z‖≤9/5→‖quotient H e X z‖≤14) ∧ quotient H e X 0=0:=by
 dsimp only
 have lp:0<L:=by linarith
 have ep:0<1/L:=one_div_pos.mpr lp
 have eu:1/L≤1/950:=one_div_le_one_div_of_le (by norm_num) lo
 have xs:=xStar_uniform lo (by linarith:H>0) hu
 have r:|xStar L H (1/L)|≤3/2:=by rw[abs_of_pos xs.1];exact xs.2.le
 have h:=de_holomorphic (by linarith:0≤H) hu ep.le eu ((xStar L H (1/L):ℝ):ℂ)
 exact ⟨whole_disk_control hp hu ep eu r (physical_zero lo hp hu),quotient_at_zero _ _ _ (h.differentiableAt (ball_mem_nhds _ (by norm_num)))⟩
#print axioms actual_physical_disk
end
end SphericalDesigns.Construction.PolarSinc
