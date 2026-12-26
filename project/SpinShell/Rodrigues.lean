import SphericalDesigns.NormalizedWaves
import Mathlib.Algebra.Polynomial.Taylor
open Polynomial
open scoped Polynomial
namespace SphereCert.SpinShell
open SphericalDesigns.Polar
noncomputable section
def quad (c s:ℝ) : ℝ[X] := C (s/2)*X^2+C c*X-C (s/2)
theorem D_affine (p:ℝ[X]) (a b:ℝ) (n:ℕ):
 derivative^[n] (p.comp (C a*X+C b))= C (a^n)*(derivative^[n] p).comp (C a*X+C b):=by
 induction n with
 | zero=>simp
 | succ n ih=>
   simp only[Function.iterate_succ_apply',ih,derivative_C_mul,derivative_comp,derivative_add,
      derivative_C,derivative_X,mul_one,add_zero,pow_succ,map_mul,mul_assoc]
theorem classical_rod (n:ℕ):
 derivative^[n] (((X:ℝ[X])^2-1)^n)= C ((2:ℝ)^n*n.factorial)*realLegendre n :=by
 let X0:ℝ[X]:=C (-1/2)*X+C (1/2)
 have quad0:X0*(1-X0)=C (-1/4:ℝ)*(X^2-1):=by
   apply Polynomial.funext; intro z; simp[X0];ring
 have base:(prodRod n).comp X0=C ((-1/4:ℝ)^n)*(X^2-1)^n:=by
   simp only[prodRod,mul_comp,pow_comp,X_comp,sub_comp,one_comp,←mul_pow]
   rw[quad0,mul_pow,map_pow]
 have num:((n.factorial:ℕ):ℝ[X])=C (n.factorial:ℝ):=by simp
 have a:=D_affine (prodRod n) (-1/2) (1/2) n
 change derivative^[n] ((prodRod n).comp X0)=C ((-1/2:ℝ)^n)*(derivative^[n] (prodRod n)).comp X0 at a
 rw[base,iterate_derivative_C_mul,←rod_real,num,mul_comp,C_comp] at a
 change C ((-1/4:ℝ)^n)*_ = C ((-1/2:ℝ)^n)*(C (n.factorial:ℝ)*realLegendre n) at a
 apply mul_left_cancel₀ (a:=C ((-1/4:ℝ)^n)) (by exact Polynomial.C_ne_zero.mpr (pow_ne_zero _ (by norm_num)))
 rw[a]
 simp only[←mul_assoc,←map_mul]
 congr 2
 rw[←mul_pow];norm_num
theorem iterate_taylor (p:ℝ[X]) (c:ℝ) (k:ℕ):
 (derivative^[k] p).eval c = (k.factorial:ℝ)*(taylor c p).coeff k:=by
 rw[taylor_coeff,←factorial_smul_hasseDeriv]
 change (k.factorial • (hasseDeriv k p)).eval c=_
 simp only[nsmul_eq_mul,eval_mul,eval_natCast]
theorem quad_translation (n:ℕ)(c s:ℝ)(circle:c^2+s^2=1):
 (taylor c (((X:ℝ[X])^2-1)^n)).comp (C s*X)=C ((2*s)^n)*quad c s ^n:=by
 have h:(C s * X+C c)^2-1=C (2*s)*quad c s:=by
   apply Polynomial.funext; intro z; simp[quad]
   linear_combination circle
 simp only[taylor_apply,comp_assoc,add_comp,X_comp,C_comp,pow_comp,sub_comp,one_comp]
 rw[h,mul_pow,map_pow]
theorem raw_quad (n m:ℕ) (c s:ℝ) (circle:c^2+s^2=1) (hs:s≠0):
 s^m*rawWave m n c = ((n+m).factorial:ℝ) / n.factorial * (quad c s^n).coeff (n+m):=by
 let h:ℝ[X]:=(X^2-1)^n
 have jet: (derivative^[n+m] h).eval c = (2:ℝ)^n*n.factorial*rawWave m n c:=by
   rw [Nat.add_comm n m,Function.iterate_add_apply]
   change (derivative^[m] (derivative^[n] (((X:ℝ[X])^2-1)^n))).eval c=_
   rw[classical_rod,iterate_derivative_C_mul,eval_mul,eval_C];rfl
 rw[iterate_taylor] at jet
 have coeff:=congrArg (fun p:ℝ[X]=>p.coeff (n+m)) (quad_translation n c s circle)
 change ((taylor c h).comp (C s*X)).coeff (n+m)=(C ((2*s)^n)*quad c s^n).coeff (n+m) at coeff
 rw[comp_C_mul_X_coeff,coeff_C_mul,mul_pow,pow_add] at coeff
 have hfactor:((2:ℝ)^n * s^n)≠0:=mul_ne_zero (pow_ne_zero _ (by norm_num)) (pow_ne_zero _ hs)
 have hn:(n.factorial:ℝ)≠0:=by positivity
 rw [div_mul_eq_mul_div,eq_div_iff hn]
 apply (mul_left_cancel₀ hfactor)
 linear_combination (s^n*s^m)*(-jet)+(↑(n+m).factorial:ℝ)*coeff
def weight (n j:ℕ):ℝ:= Real.sqrt ((j.factorial:ℝ)*(2*n-j).factorial)/n.factorial
def trueShell (n j:ℕ)(c s:ℝ):ℝ:=weight n j*(quad c s^n).coeff j
theorem norm_convert (m k:ℕ):
 waveNorm m k * ((m+k+m).factorial:ℝ) / (m+k).factorial =
 Real.sqrt (2*(m+k:ℝ)+1) * weight (m+k) (m+k+m):=by
 have hj : 2*(m+k)-(m+k+m)=k:=by omega
 have hk :m+k+m=2*m+k:=by omega
 apply (sq_eq_sq₀ (div_nonneg (mul_nonneg (waveNorm_pos _ _).le (by positivity)) (by positivity)) (mul_nonneg (Real.sqrt_nonneg _) (by unfold weight; positivity))).mp
 unfold weight
 rw[hj]
 simp only[div_pow,mul_pow,waveNorm_sq,hk,Nat.cast_add,
  Real.sq_sqrt (by positivity:0≤(2:ℝ)*(m+k)+1),
  Real.sq_sqrt (by positivity:0≤((2*m+k).factorial:ℝ)*k.factorial)]
 have hf:((2*m+k).factorial:ℝ)≠0:=by positivity
 have hnf:((m+k).factorial:ℝ)≠0:=by positivity
 field_simp [hf,hnf]
/-- The real positive-order analytic wave of the source, not a new family. -/
theorem positive_actual (m k:ℕ) (c s:ℝ)(circle:c^2+s^2=1)(hs:s≠0):
 actualWave m k s c = Real.sqrt (2*(m+k:ℝ)+1)* trueShell (m+k) (m+k+m) c s :=by
 unfold actualWave trueShell
 rw[mul_assoc,raw_quad (m+k) m c s circle hs,←mul_assoc,←mul_div_assoc,norm_convert,mul_assoc]
#print axioms raw_quad
#print axioms positive_actual
end
end SphereCert.SpinShell
