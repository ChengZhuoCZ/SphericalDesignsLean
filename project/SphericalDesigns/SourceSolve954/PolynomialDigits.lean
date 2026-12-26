import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Tactic
namespace SphericalDesigns.Construction.ExactWordConvolution
open Polynomial Finset
noncomputable section
set_option maxHeartbeats 750000
/-- Kronecker substitution with signed digits. This is injective on all polynomials
with pointwise coefficient difference less than the radix, in any degree. -/
theorem vanish_by_radix (B:ℤ)(pos:0<B)(p:Polynomial ℤ)(ev:p.eval B=0)
 (bound:∀k,|p.coeff k|<B):p=0:=by
 have head (q:Polynomial ℤ)(e:q.eval B=0)(b:|q.coeff 0|<B):
   q.coeff 0=0 ∧ q.divX.eval B=0:=by
  have h:=congrArg (Polynomial.eval B) (X_mul_divX_add q)
  simp only[eval_add,eval_mul,eval_X,eval_C,e] at h
  have d:B∣q.coeff 0:=⟨-q.divX.eval B,by linear_combination h⟩
  have z:q.coeff 0=0:=by
   by_contra n
   exact (not_lt_of_ge (Int.le_of_dvd (abs_pos.mpr n) ((dvd_abs B _).mpr d))) b
  refine ⟨z,?_⟩
  rw[z,add_zero] at h;exact (mul_eq_zero.mp h).resolve_left pos.ne'
 have each(k:ℕ)(q:Polynomial ℤ)(e:q.eval B=0)(b:∀j,|q.coeff j|<B):q.coeff k=0:=by
  induction k generalizing q with
  | zero=>exact (head q e (b 0)).1
  | succ k ih=>
   rw[←Polynomial.coeff_divX]
   exact ih q.divX (head q e (b 0)).2 (fun j=>by rw[coeff_divX];exact b _)
 ext k;simpa using each k p ev bound
theorem equal_by_radix (B:ℤ)(pos:0<B)(p q:Polynomial ℤ)(ev:p.eval B=q.eval B)
 (bound:∀k,|p.coeff k-q.coeff k|<B):p=q:=by
 apply sub_eq_zero.mp;apply vanish_by_radix B pos
 · simpa only[eval_sub,ev,sub_self]
 · simpa only[coeff_sub] using bound
def vec (n:ℕ)(x:ℕ→ℤ):Polynomial ℤ:=∑i∈range n,monomial i (x i)
theorem coeff_vec(n:ℕ)(x:ℕ→ℤ)(k:ℕ):(vec n x).coeff k=if k<n then x k else 0:=by
 classical
 simp only[vec,finset_sum_coeff,coeff_monomial]
 by_cases h:k<n
 · rw[if_pos h,sum_eq_single k]
   · simp
   · intro b _ ne;simp[ne]
   · simp[h]
 · rw[if_neg h];apply sum_eq_zero;intro i hi
   have ne:i≠k:=by have:=mem_range.mp hi;omega
   simp[ne]
theorem eval_vec(n:ℕ)(x:ℕ→ℤ)(B:ℤ):(vec n x).eval B=∑i∈range n,x i*B^i:=by
 simp[vec,eval_finset_sum,eval_monomial]
#print axioms equal_by_radix
end
end SphericalDesigns.Construction.ExactWordConvolution
