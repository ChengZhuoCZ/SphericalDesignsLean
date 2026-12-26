import SphericalDesigns.ResidueParseval
namespace SphericalDesigns.Construction
open Finset Complex ZMod AddChar
open scoped ComplexConjugate
noncomputable section
variable {N:ℕ}[NeZero N]
def synth(a:ZMod N→ℂ)(j:ZMod N):ℂ:=∑r:ZMod N,a r*stdAddChar (r*j)
lemma zero_coeff(a:ZMod N→ℂ):(∑j,synth a j)=(N:ℂ)*a 0:=by
 have h:=residue_pairing a (fun r:ZMod N=>if r=0 then (1:ℂ) else 0)
 simpa only[ite_mul,zero_mul,one_mul,Finset.sum_ite_eq',Finset.mem_univ,if_true,
   zero_mul,AddChar.map_zero_eq_one,map_one,mul_one,apply_ite,map_zero,mul_ite,
   Finset.sum_ite_eq, mul_zero, synth] using h
def nonconstant(a:ZMod N→ℂ)(r:ZMod N):ℂ:=if r=0 then 0 else a r
lemma raw_center(a:ZMod N→ℂ)(j:ZMod N):
 synth (nonconstant a) j=synth a j-(∑x,synth a x)/(N:ℂ):=by
 rw[zero_coeff,mul_div_cancel_left₀ _ (NeZero.ne (N:ℂ))]
 unfold synth
 have h(r:ZMod N):nonconstant a r*stdAddChar (r*j)=a r*stdAddChar (r*j)-(if r=0 then a 0 else 0):=by
  by_cases z:r=0
  · subst r;simp [nonconstant]
  · simp [nonconstant,z]
 simp_rw[h];rw[Finset.sum_sub_distrib];simp
theorem centered_fourier_energy(a:ZMod N→ℂ):
 (∑j,‖synth a j-(∑x,synth a x)/(N:ℂ)‖^2)=(N:ℝ)*∑r,‖nonconstant a r‖^2:=by
 simp_rw[←raw_center];exact residue_parseval _
#print axioms centered_fourier_energy
end
end SphericalDesigns.Construction
