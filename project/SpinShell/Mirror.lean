import SpinShell.Rodrigues
import Mathlib.Algebra.Polynomial.Reverse
open Polynomial
open scoped Polynomial
namespace SphereCert.SpinShell
noncomputable section
theorem quad_degree (c s:ℝ):(quad c s).natDegree≤2:=by
 unfold quad
 compute_degree
theorem reflect_quad (c s:ℝ):
 reflect 2 (quad c s)= - (quad c s).comp (C (-1)*X):=by
 have h : quad c s=C (s/2)*X^2+C c*X^1+C (-(s/2)):=by simp [quad,sub_eq_add_neg]
 conv_lhs => rw[h,reflect_add,reflect_add,reflect_C_mul_X_pow,reflect_C_mul_X_pow,reflect_C]
 norm_num[revAt_le,quad,add_comp,sub_comp,mul_comp,C_comp,X_comp,pow_comp]
 ring
theorem reflect_shell (n:ℕ)(c s:ℝ):
 reflect (2*n) (quad c s^n)=C ((-1:ℝ)^n)*(quad c s^n).comp (C (-1)*X):=by
 induction n with
 | zero =>
   simp only[Nat.mul_zero,pow_zero,map_one,one_comp,one_mul]
   rw[← C_1,reflect_C,pow_zero,mul_one]
 | succ n ih =>
   rw [show 2*(n+1)=2*n+2 by omega,pow_succ,reflect_mul _ _ _ (quad_degree c s),ih,reflect_quad,pow_succ,map_mul,mul_comp]
   · simp;ring
   · exact natDegree_pow_le.trans (by simpa only[Nat.mul_comm] using Nat.mul_le_mul_right n (quad_degree c s))
theorem reflected_coeff (n m:ℕ)(hm:m≤n)(c s:ℝ):
 (quad c s ^n).coeff (n-m)=(-1:ℝ)^m*(quad c s^n).coeff (n+m):=by
 have h:=congrArg (fun p:ℝ[X]=>p.coeff (n+m)) (reflect_shell n c s)
 change (reflect (2*n) (quad c s^n)).coeff (n+m)=(C ((-1:ℝ)^n)*(quad c s ^n).comp (C (-1)*X)).coeff (n+m) at h
 rw[coeff_reflect,revAt_le (show n+m≤2*n by omega),show 2*n-(n+m)=n-m by omega,coeff_C_mul,comp_C_mul_X_coeff] at h
 rw[h,pow_add]
 calc _ = (((-1:ℝ)*(-1))^n) * ((-1:ℝ)^m*(quad c s^n).coeff (n+m)):=by rw[mul_pow];ring
      _ = _ :=by norm_num
theorem negative_actual (n m:ℕ)(hm:m≤n)(c s:ℝ):
 trueShell n (n-m) c s=(-1:ℝ)^m*trueShell n (n+m) c s:=by
 unfold trueShell weight
 rw[show 2*n-(n-m)=n+m by omega,show 2*n-(n+m)=n-m by omega,reflected_coeff n m hm]
 rw[mul_comm ((n-m).factorial:ℝ)];ring
#print axioms negative_actual
end
end SphereCert.SpinShell
