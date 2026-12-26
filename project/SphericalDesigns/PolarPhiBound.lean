import SphericalDesigns.PolarDiskMajor
namespace SphericalDesigns.Construction.PolarSinc
open Complex Finset
noncomputable section
set_option maxHeartbeats 1300000
def phiC(z:ℂ):ℂ:=((sincC z)⁻¹-1)/z
def phiTerm(n:ℕ)(z:ℂ):ℂ:= (weighted (n+1):ℂ)/3*(z/3)^(2*n+1)
theorem phi_sum(z:ℂ)(hz:‖z‖<3):HasSum (fun n=>phiTerm n z) (phiC z):=by
 by_cases zz:z=0
 · subst z;simpa[phiTerm,phiC] using (hasSum_zero (α:=ℂ) (β:=ℕ))
 have h:=(hasSum_nat_add_iff' 1).mpr (weighted_sum z hz)
 have b0:weighted 0=1:=by unfold weighted;rw[first49 0 (by omega)];decide +kernel
 simp only[Finset.sum_range_one,b0,Rat.cast_one,pow_zero,mul_one] at h
 apply (h.div_const z).congr_fun
 intro n;unfold phiTerm cscale;push_cast;rw[div_pow,div_pow,←pow_mul,pow_succ]
 have n2:2*(n+1)=2*n+1+1:=by omega
 rw[n2,pow_succ,pow_succ];field_simp;ring_nf;rw[show (3:ℂ)^(n*2)=9^n by rw[mul_comm n 2,pow_mul];norm_num]
lemma pow_difference(x y:ℂ){r:ℝ}(hx:‖x‖≤r)(hy:‖y‖≤r)(n:ℕ):
 ‖x^(n+1)-y^(n+1)‖≤((n:ℝ)+1)*r^n*‖x-y‖:=by
 have hr:0≤r:=(norm_nonneg x).trans hx
 induction n with
 |zero=>simp
 |succ n ih=>
   rw[show x^(n+1+1)-y^(n+1+1)=(x^(n+1)-y^(n+1))*x+y^(n+1)*(x-y) by ring]
   have tri:=norm_add_le ((x^(n+1)-y^(n+1))*x) (y^(n+1)*(x-y))
   rw[norm_mul,norm_mul,norm_pow] at tri
   have a:=mul_le_mul ih hx (norm_nonneg _) (by positivity)
   have b:=mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hy (n+1)) (norm_nonneg (x-y))
   exact tri.trans ((add_le_add a b).trans_eq (by push_cast;rw[pow_succ];ring))
lemma one_phi_difference(n:ℕ)(z w:ℂ)(hz:‖z‖≤27/10)(hw:‖w‖≤27/10):
 ‖phiTerm n z-phiTerm n w‖≤dweight (n+1)*‖z-w‖:=by
 have h0(a:ℂ)(ha:‖a‖≤27/10):‖a/3‖≤9/10:=by rw[norm_div,Complex.norm_ofNat];linarith
 have h:=pow_difference (z/3) (w/3) (h0 z hz) (h0 w hw) (2*n)
 have dis:‖z/3-w/3‖=‖z-w‖/3:=by rw[←sub_div,norm_div,Complex.norm_ofNat]
 rw[dis,pow_mul] at h
 unfold phiTerm;rw[←mul_sub,norm_mul,norm_div,Complex.norm_ratCast,Complex.norm_ofNat]
 unfold dweight;rw[if_neg (by omega),Nat.add_sub_cancel];push_cast at h ⊢
 have v:=mul_le_mul_of_nonneg_left h (show 0≤|(weighted (n+1):ℝ)|/3 by positivity)
 convert v using 1 <;> norm_num <;> ring
theorem phi_lipschitz(z w:ℂ)(hz:‖z‖≤27/10)(hw:‖w‖≤27/10):
 ‖phiC z-phiC w‖≤(26/5)*‖z-w‖:=by
 have a:= (phi_sum z (by linarith)).sub (phi_sum w (by linarith))
 have s:Summable fun n=>dweight (n+1):=(summable_nat_add_iff 1).mpr disk_derivative_major.1
 have s':Summable fun n=>‖phiTerm n z-phiTerm n w‖:=Summable.of_nonneg_of_le (fun _=>norm_nonneg _) (fun n=>one_phi_difference n z w hz hw) (s.mul_right _)
 have e:=disk_derivative_major.1.sum_add_tsum_nat_add 1;rw[Finset.sum_range_one,show dweight 0=0 by simp[dweight],zero_add] at e
 rw[←a.tsum_eq]
 apply (norm_tsum_le_tsum_norm s').trans
 have wle:=s'.tsum_le_tsum (fun n=>one_phi_difference n z w hz hw) (s.mul_right _)
 rw[tsum_mul_right] at wle
 exact wle.trans (mul_le_mul_of_nonneg_right (e.trans_le disk_derivative_major.2.le) (norm_nonneg _))
#print axioms phi_lipschitz
end
end SphericalDesigns.Construction.PolarSinc
