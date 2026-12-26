import SphericalDesigns.Mass954.Seed
import SphericalDesigns.LatitudeTauGrid
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset Real Complex BoxFFT Kernel
noncomputable section
set_option maxHeartbeats 500000
/-- Summation by parts with both end terms visible; no reflection of the two
central masses is used. -/
lemma prefix_abel(R:ℕ→ℂ)(z:ℂ)(n:ℕ):
 (∑j∈range n,(R (j+1)-R j)*z^j)=
  (1-z)*(∑j∈range n,R (j+1)*z^j)+R n*z^n-R 0:=by
 induction n with
 | zero=>simp
 | succ n ih=>rw[sum_range_succ,sum_range_succ,ih,pow_succ];ring
lemma actual_increment(j:Fin 504):
 (mass j:ℝ)-ideal j=discrepancy (j.val+1)-discrepancy j.val:=by
 have h:counts j.val≤counts (j.val+1):=(actual_discrete.2.1 j).1.le
 unfold mass discrepancy cumulative;rw[Nat.cast_sub h,sum_range_succ];ring
theorem rounded_character(z:ℂ):
 (∑j:Fin 504,((mass j:ℂ)-(ideal j:ℂ))*z^j.val)=
    (1-z)*(∑j:Fin 504,(discrepancy (j.val+1):ℂ)*z^j.val):=by
 have d0:discrepancy 0=0:=by simp[discrepancy,cumulative,actual_discrete.1.1]
 have dN:discrepancy 504=0:=by norm_num[discrepancy,actual_discrete.1.2.1,total]
 have e:=prefix_abel (fun j=>(discrepancy j:ℂ)) z 504
 rw[d0,dN] at e
 simp only[Complex.ofReal_zero,zero_mul,add_zero,sub_zero,←Fin.sum_univ_eq_sum_range] at e
 rw[←e];apply sum_congr rfl;intro j _
 have a:=congrArg ((↑):ℝ→ℂ) (actual_increment j)
 push_cast at a;rw[a]
/-- The tau window has the exact multiplier required by the telescoped
integer-minus-nominal masses, also at zero (both sides vanish there). -/
lemma tau_difference(x:ℝ):
 ((2*π*x:ℝ):ℂ)*I*tauFun x=Complex.exp (((2*π*x:ℝ):ℂ)*I)-1:=by
 by_cases x0:x=0
 · subst x;simp
 let c:ℂ:=((2*π*x:ℝ):ℂ)*I
 have nc:c≠0:=by dsimp[c];apply mul_ne_zero _ I_ne_zero;exact_mod_cast mul_ne_zero (mul_ne_zero (by norm_num:(2:ℝ)≠0) pi_ne_zero) x0
 have T:tauFun x=(Complex.exp c-1)/c:=by
  calc
   _=∫t in (0:ℝ)..1,Complex.exp (c*(t:ℂ)):=by
    unfold tauFun
    apply congrArg (fun f:ℝ→ℂ=>∫t in (0:ℝ)..1,f t)
    funext t;apply congrArg Complex.exp;unfold c;push_cast;ring
   _=_:=by rw[integral_exp_mul_complex nc];simp
 change c*tauFun x=Complex.exp c-1
 rw[T,mul_comm c,div_mul_cancel₀ _ nc]
#print axioms rounded_character
#print axioms tau_difference
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
