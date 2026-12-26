import SphericalDesigns.NormalizedWaves
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
namespace SphericalDesigns.Polar
open Real Polynomial
noncomputable section
lemma real_low(x:ℝ):rawWave 0 0 x=1 ∧ rawWave 0 1 x=x:=by
 norm_num [rawWave,realLegendre,shReal,shiftedLegendre,Finset.sum_range_succ,Nat.choose,eval_comp]
 <;>ring
/-- Direct Bonnet proof on the hyperbolic axis, not an assumed complex
large-order decay or an integral representation of Legendre polynomials. -/
theorem outer_legendre_bound(l:ℕ){x r:ℝ}(x1:1≤x)(rp:0<r)(rx:x≤r)(ch:2*x*r≤r^2+1):
 0≤rawWave 0 l x ∧ rawWave 0 l x≤r^l:=by
 let P:=fun n=>rawWave 0 n x
 have H:∀n,0≤P n ∧ P n≤P (n+1) ∧ P (n+1)≤r*P n:=by
  intro n;induction n with
  | zero=>simp only[Nat.zero_add,P,(real_low x).1,(real_low x).2,mul_one];exact ⟨zero_le_one,x1,rx⟩
  | succ n ih=>
    have hstep:((n:ℝ)+2)*P (n+2)=(2*(n:ℝ)+3)*x*P (n+1)-((n:ℝ)+1)*P n:=by
     have e:=raw_bonnet 0 n x
     simp only[Nat.zero_add,Nat.cast_zero,zero_add,mul_zero,zero_mul] at e
     dsimp only[P];linear_combination e
    have np:0≤(n:ℝ):=by positivity
    have p:0≤P (n+1):=ih.1.trans ih.2.1
    have pos:0<(n:ℝ)+2:=by positivity
    refine ⟨p,?_,?_⟩
    · apply le_of_mul_le_mul_left (a:=(n:ℝ)+2) _ pos
      rw[hstep]
      nlinarith only[mul_nonneg (show 0≤(2*n+3:ℝ) by positivity) (mul_nonneg (sub_nonneg.mpr x1) p),
         mul_nonneg (show 0≤(n:ℝ)+1 by positivity) (sub_nonneg.mpr ih.2.1)]
    · apply le_of_mul_le_mul_left (a:=r*((n:ℝ)+2)) _ (mul_pos rp pos)
      nlinarith only[mul_nonneg (mul_nonneg (show 0≤((n:ℝ)+1) by positivity) (sub_nonneg.mpr ch)) p,
        mul_nonneg (show 0≤(n:ℝ)+1 by positivity) (sub_nonneg.mpr ih.2.2),
        mul_nonneg (mul_nonneg rp.le (sub_nonneg.mpr rx)) p,congrArg (fun z:ℝ=>r*z) hstep]
 change 0≤P l ∧ P l≤r^l
 refine ⟨(H l).1,?_⟩
 induction l with
 |zero=>simp only[pow_zero,P,(real_low x).1,le_refl]
 |succ n ih=>exact (H n).2.2.trans ((mul_le_mul_of_nonneg_left ih rp.le).trans_eq (pow_succ' r n).symm)
theorem hyperbolic_legendre_bound(l:ℕ){v:ℝ}(hv:0≤v):
 0≤rawWave 0 l (cosh v) ∧ rawWave 0 l (cosh v)≤(exp v)^l:=by
 have h:2*cosh v*exp v=exp v^2+1:=by rw[cosh_eq,exp_neg];field_simp <;>ring
 have rx:cosh v≤exp v:=by rw[←cosh_add_sinh];linarith only[sinh_nonneg_iff.mpr hv]
 exact outer_legendre_bound l (one_le_cosh _) (exp_pos _) rx h.le
#print axioms hyperbolic_legendre_bound
end
end SphericalDesigns.Polar
