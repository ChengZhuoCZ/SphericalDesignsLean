import SphericalDesigns.CenteredResidues
import SphericalDesigns.LatitudeOrbit
namespace SphericalDesigns.Construction
open Finset Complex ZMod SphericalDesigns.Polar
open scoped ComplexConjugate
noncomputable section
variable {N:ℕ} [NeZero N] {I:Type*} [Fintype I]
def phaseFold (o:I→ZMod N)(a:I→ℂ)(r:ZMod N):ℂ:=
 ∑i,((if o i=r then a i else 0)+(if -o i=r then conj (a i) else 0))/2
def realRing(o:I→ZMod N)(a:I→ℂ)(j:ZMod N):ℝ:= (∑i,a i*stdAddChar (o i*j)).re
lemma synth_real (o:I→ZMod N)(a:I→ℂ)(j:ZMod N):
 synth (phaseFold o a) j=(realRing o a j:ℂ):=by
 classical
 unfold synth phaseFold realRing
 simp_rw[sum_mul]
 rw[sum_comm]
 simp only[Complex.re_sum,Complex.ofReal_sum]
 apply sum_congr rfl;intro i _
 rw[Complex.re_eq_add_conj,map_mul (starRingEnd ℂ),←AddChar.map_neg_eq_conj,←neg_mul]
 calc _ = (∑r:ZMod N, ((if o i=r then a i else 0)*stdAddChar (r*j)+(if -o i=r then conj (a i) else 0)*stdAddChar (r*j)))/2:=by rw[sum_div];apply sum_congr rfl;intro r _;ring
      _ = _:=by simp only[sum_add_distrib,ite_mul,zero_mul,sum_ite_eq,mem_univ,if_true]
lemma real_ring_energy(o:I→ZMod N)(a:I→ℂ):
 (∑j,(realRing o a j)^2)=(N:ℝ)*∑r,‖phaseFold o a r‖^2:=by
 have v:=residue_parseval (phaseFold o a)
 change (∑j,‖synth (phaseFold o a) j‖^2)=_ at v
 simpa only[synth_real,Complex.norm_real,Real.norm_eq_abs,sq_abs] using v
lemma real_centered_energy(o:I→ZMod N)(a:I→ℂ):
 (∑j,(realRing o a j-(∑h,realRing o a h)/(N:ℝ))^2)=
 (N:ℝ)*∑r,‖nonconstant (phaseFold o a) r‖^2:=by
 have v:=centered_fourier_energy (phaseFold o a)
 simpa only[synth_real,←Complex.ofReal_sum,←Complex.ofReal_natCast,←Complex.ofReal_div,←Complex.ofReal_sub,
   Complex.norm_real,Real.norm_eq_abs,sq_abs] using v
lemma nat_character(n j:ℕ):
 stdAddChar ((n:ZMod N)*(j:ZMod N))=(rootUnity N)^(n*j):=by
 have e:=ZMod.stdAddChar_coe (N:=N) (((n*j:ℕ):ℤ))
 rw[←Nat.cast_mul]
 push_cast at e
 rw[←Nat.cast_mul] at e
 rw[e,rootUnity,←Complex.exp_nat_mul]
 congr 1;push_cast;ring
#print axioms synth_real
#print axioms real_centered_energy
end
end SphericalDesigns.Construction
