import SphericalDesigns.LatitudePolynomial.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
open Finset NormedSpace
namespace SphericalDesigns.Construction.Latitude
noncomputable section
set_option maxHeartbeats 900000
def hR:ℝ:=1/2
/-- Constant and linear coefficients at the unsplit reference pair, with
zero and first degree treated before nontruncated predecessor arithmetic. -/
theorem origin_pair(n:ℕ)(z v:ℝ):
 originLinear n z v=((hR^n+(-hR)^n)/2+
  (n:ℝ)/2*((z+2*v)*hR^(n-1)+(z-2*v)*(-hR)^(n-1)))/(n.factorial:ℝ):=by
 rcases n with _|m
 · norm_num[originLinear,hR]
 rcases m with _|k
 · norm_num[originLinear,hR] <;> ring
 have o:Even (k+2) ↔ Even k:=by simp only[even_iff_two_dvd]; omega
 have p:Even (k+1) ↔ ¬Even k:=by simp only[even_iff_two_dvd]; omega
 change ((if Even (k+2) then hR^(k+2)+(k+2:ℕ)*hR^k*v
   else (k+2:ℕ)*hR^(k+1)*z)/(Nat.factorial (k+2):ℝ))=
 ((hR^(k+2)+(-hR)^(k+2))/2+(k+2:ℕ)/2*((z+2*v)*hR^(k+1)+(z-2*v)*(-hR)^(k+1)))/(Nat.factorial (k+2):ℝ)
 by_cases e:Even k
 · have e2:=o.mpr e
   have o1:Odd (k+1):=Nat.not_even_iff_odd.mp (fun w=>p.mp w e)
   rw[if_pos e2,e2.neg_pow,o1.neg_pow]
   push_cast;rw[pow_succ hR k];unfold hR;ring
 · have o2:Odd (k+2):=Nat.not_even_iff_odd.mp (fun w=>e (o.mp w))
   have e1:=p.mpr e
   rw[if_neg (fun w=>e (o.mp w)),o2.neg_pow,e1.neg_pow]
   push_cast;ring
def powSource(a t:ℂ)(n:ℕ):ℂ:=(t*a)^n/n.factorial
def shifted(a t:ℂ):ℕ→ℂ
 | 0=>0
 | n+1=>t*powSource a t n
lemma powSource_sum(a t:ℂ):HasSum (powSource a t) (Complex.exp (t*a)):=by
 rw[Complex.exp_eq_exp_ℂ];exact expSeries_div_hasSum_exp ℂ _
lemma shifted_sum(a t:ℂ):HasSum (shifted a t) (t*Complex.exp (t*a)):=by
 rw[←hasSum_nat_add_iff' 1];simpa[shifted] using (powSource_sum a t).mul_left t
lemma shifted_coeff(a t:ℂ)(n:ℕ):
 shifted a t n=t^n*((n:ℂ)*a^(n-1))/(n.factorial:ℂ):=by
 cases n with
 | zero=>simp[shifted]
 | succ n=>
   simp only[shifted,powSource,Nat.add_one_sub_one,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add_one,mul_pow,pow_succ t]
   have den:(n.factorial:ℂ)≠0:=by exact_mod_cast n.factorial_ne_zero
   have nx:((n:ℂ)+1)≠0:=by exact_mod_cast Nat.succ_ne_zero n
   field_simp <;> ring
theorem origin_generating(t:ℂ)(z v:ℝ):
 HasSum (fun n=>t^n*(originLinear n z v:ℂ))
 (((Complex.exp (t*(hR:ℂ))+Complex.exp (t*(-hR:ℂ)))/2)+
    ((z+2*v:ℝ):ℂ)/2*(t*Complex.exp (t*(hR:ℂ)))+
    ((z-2*v:ℝ):ℂ)/2*(t*Complex.exp (t*(-hR:ℂ)))):=by
 let a:ℂ:=(hR:ℝ);let Z:ℂ:=z;let V:ℂ:=v
 have H:=((((powSource_sum a t).add (powSource_sum (-a) t)).div_const 2).add
        ((shifted_sum a t).mul_left ((Z+2*V)/2))).add ((shifted_sum (-a) t).mul_left ((Z-2*V)/2))
 convert H using 1
 · funext n;rw[origin_pair];simp only[powSource,shifted_coeff,mul_pow];push_cast;dsimp[Z,V,a];ring
 · dsimp[Z,V,a];push_cast;ring
#print axioms origin_generating
end
end SphericalDesigns.Construction.Latitude
