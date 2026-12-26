import SphericalDesigns.WindMasks.Profile
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev
namespace SphericalDesigns.Mask.Tail
open Real Polynomial Polynomial.Chebyshev
noncomputable section
set_option maxHeartbeats 800000
def tv(n:ℕ)(u:ℝ):ℝ:=(T ℝ (n:ℤ)).eval u
def uv(n:ℕ)(u:ℝ):ℝ:=(U ℝ (n:ℤ)).eval u
lemma tv_next(n:ℕ)(u:ℝ):tv (n+2) u=2*u*tv (n+1) u-tv n u:=by
 simp[tv,T_add_two]
lemma tv_flip(n:ℕ)(u:ℝ):tv n (-u)=(-1:ℝ)^n*tv n u:=by
 induction n using Nat.twoStepInduction with
 |zero=>simp[tv]
 |one=>simp[tv]
 |more k ih0 ih1=>rw[tv_next,tv_next,ih0,ih1];simp only[pow_add,pow_one,pow_two];ring
lemma abs_tv(n:ℕ)(u:ℝ):abs (tv n u)=abs (tv n (abs u)):=by
 by_cases h:0≤u
 · rw[abs_of_nonneg h]
 · rw[abs_of_neg (lt_of_not_ge h),tv_flip,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
lemma tv_inside(n:ℕ){u:ℝ}(h:|u|≤1):|tv n u|≤1:=by
 rw[tv,←cos_arccos (abs_le.mp h).1 (abs_le.mp h).2,T_real_cos]
 exact abs_le.mpr ⟨neg_one_le_cos _,cos_le_one _⟩
lemma tv_outside(n:ℕ){u z:ℝ}(z1:1≤z)(link:z+z⁻¹=2*|u|):|tv n u|≤z^n:=by
 have zp:0<z:=zero_lt_one.trans_le z1
 have eq:cosh (log z)=|u|:=by rw[cosh_eq,exp_log zp,exp_neg,exp_log zp];linarith only[link]
 rw[abs_tv,tv,←eq,T_real_cosh,abs_of_pos (cosh_pos _)]
 have vp:0≤(n:ℝ)*log z:=mul_nonneg (Nat.cast_nonneg _) (log_nonneg z1)
 have h:=exp_le_exp.mpr (show -((n:ℝ)*log z)≤(n:ℝ)*log z by linarith)
 simp only[Int.cast_natCast,cosh_eq,exp_nat_mul,exp_log zp] at h ⊢
 linarith only[h]
lemma uv_general {z u:ℝ}(zp:0≤z)(uz:|u|≤z)(tcap:∀n,|tv n u|≤z^n)(n:ℕ):
 |uv n u|≤(n+1:ℝ)*z^n:=by
 induction n with
 |zero=>simp[uv]
 |succ k ih=>
   have recur : uv (k+1) u=u*uv k u+tv (k+1) u:=by
    simp only[uv,tv,Nat.cast_succ,U_eq_X_mul_U_add_T,Polynomial.eval_add,Polynomial.eval_mul,Polynomial.eval_X]
   rw[recur]
   apply (abs_add_le ..).trans
   rw[abs_mul]
   have H:=mul_le_mul uz ih (abs_nonneg _) zp
   have h:=tcap (k+1)
   simp only[Nat.cast_succ,pow_succ] at h ⊢
   linarith only[H,h]
lemma uv_inside_sharp(n:ℕ){u:ℝ}(h:|u|≤3/4):|uv n u|≤2:=by
 have hu:=abs_le.mp h
 have cl:=cos_arccos (show -1≤u by linarith only[hu.1]) (show u≤1 by linarith only[hu.2])
 have ss:=sin_sq_add_cos_sq (arccos u)
 rw[cl] at ss
 have ps:0≤sin (arccos u):=by rw[sin_arccos];positivity
 have su:u^2≤(3/4:ℝ)^2:=sq_le_sq' hu.1 hu.2
 have hsin:1/2≤sin (arccos u):=by nlinarith only[ss,ps,su]
 have eq:=U_real_cos (arccos u) (n:ℤ)
 rw[cl] at eq
 have eb:abs (uv n u)*sin (arccos u)≤1:=by
   rw[uv,←abs_of_nonneg ps,←abs_mul,eq]
   exact abs_le.mpr ⟨neg_one_le_sin _,sin_le_one _⟩
 nlinarith only[eb,mul_le_mul_of_nonneg_left hsin (abs_nonneg (uv n u))]
#print axioms tv_outside
#print axioms uv_inside_sharp
end
end SphericalDesigns.Mask.Tail
