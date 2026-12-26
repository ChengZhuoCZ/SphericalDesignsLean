import SphericalDesigns.LatitudeGridCells
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
namespace SphericalDesigns.Construction.BoxFFT.Param
open Real Finset Set SphereCert.Support
noncomputable section
set_option maxHeartbeats 1600000
theorem shifted (f:ℝ→ℝ)(hf:∀k:ℕ,ContDiff ℝ k f)(c z:ℝ)(n:ℕ):
 iteratedDeriv n (fun t:ℝ=>f (c+z*t))=fun t=>z^n*iteratedDeriv n f (c+z*t):=by
 let g:=fun u:ℝ=>f (c+u)
 have gdiff:ContDiff ℝ n g:=(hf n).comp (contDiff_const.add contDiff_id)
 have eq:=iteratedDeriv_comp_const_mul gdiff z
 simpa only[g,iteratedDeriv_comp_const_add] using eq
def polyParam (f:ℝ→ℝ)(n:ℕ)(c z:ℝ):ℝ:=
  ∑k∈range (n+1), z^k*(iteratedDeriv k f c)/(k.factorial:ℝ)
/-- Parameter step has arbitrary sign. The Taylor point is picked on the
unit segment t↦c+t*z, so this is also valid below the center of each box. -/
theorem remainder (f:ℝ→ℝ)(hf:∀k:ℕ,ContDiff ℝ k f)(bd:∀k x,|iteratedDeriv k f x|≤1)
 (n:ℕ)(c z:ℝ):|f (c+z)-polyParam f n c z|≤|z|^(n+1)/((n+1).factorial:ℝ):=by
 let g:=fun t:ℝ=>f (c+z*t)
 have co(k:ℕ):ContDiff ℝ k g:=(hf k).comp (contDiff_const.add (contDiff_const.mul contDiff_id))
 have eq:taylorWithinEval g n (Set.Icc 0 1) 0 1=polyParam f n c z:=by
  rw[taylor_within_apply];apply sum_congr rfl;intro k hk
  rw[iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc (show (0:ℝ)<1 by norm_num)) (co k).contDiffAt (show (0:ℝ)∈Set.Icc 0 1 by simp)]
  change _ • iteratedDeriv k (fun t:ℝ=>f (c+z*t)) 0=_
  rw[shifted f hf];simp only[sub_zero,one_pow,mul_one,mul_zero,add_zero,smul_eq_mul];ring
 obtain ⟨y,_,yEq⟩:=taylor_mean_remainder_lagrange_iteratedDeriv (n:=n) (show (0:ℝ)<1 by norm_num) (co (n+1)).contDiffOn
 rw[eq] at yEq
 change f (c+z*1)-polyParam f n c z=iteratedDeriv (n+1) (fun t:ℝ=>f (c+z*t)) y * _ /_ at yEq
 rw[shifted f hf] at yEq
 simp only[mul_one,sub_zero,one_pow] at yEq
 rw[yEq,abs_div,abs_mul,abs_pow,abs_of_nonneg (by positivity:(0:ℝ)≤(n+1).factorial)]
 apply div_le_div_of_nonneg_right _ (by positivity)
 simpa only[mul_one] using mul_le_mul_of_nonneg_left (bd (n+1) (c+z*y)) (abs_nonneg z |> fun h=>pow_nonneg h (n+1))
def angleTerms : ℕ→ℝ→ℝ×ℝ
 | 0 => fun a=>(sin a,cos a)
 | n+1 => fun a=> ((angleTerms n a).2,-(angleTerms n a).1)
theorem realTerms(n:ℕ)(a:ℝ):angleTerms n a=(iteratedDeriv n Real.sin a,iteratedDeriv n Real.cos a):=by
 induction n with
 |zero=>simp[angleTerms]
 |succ n ih=>simp[angleTerms,ih,Real.iteratedDeriv_add_one_sin,Real.iteratedDeriv_add_one_cos]
def trigPoly(s:Bool)(n:ℕ)(c z:ℝ):ℝ:=∑k∈range (n+1),(z^k/(k.factorial:ℝ))*
    (if s then (angleTerms k c).1 else (angleTerms k c).2)
def tf (s:Bool):ℝ→ℝ:=if s then sin else cos
lemma trigPoly_eq(s:Bool)(n:ℕ)(c z:ℝ): trigPoly s n c z=polyParam (tf s) n c z:=by
 unfold trigPoly polyParam;apply sum_congr rfl;intro k _;rw[realTerms];cases s <;> simp only[tf,Bool.false_eq_true,ite_false,ite_true] <;>ring
theorem source_series(s:Bool)(n:ℕ)(a0 t ε:ℝ):|tf s ((a0+ε)*t)-trigPoly s n (a0*t) (ε*t)|≤|ε*t|^(n+1)/((n+1).factorial:ℝ):=by
 rw[add_mul,trigPoly_eq];apply remainder
 · intro k;cases s <;>simp only[tf,Bool.false_eq_true,ite_false,ite_true] <;>fun_prop
 · intro k x;cases s
   · exact (trig_deriv_bound k x).2
   · exact (trig_deriv_bound k x).1
theorem manuscript_fifth (s:Bool)(a0 t ε δ:ℝ)(bt:|t|≤55/100)(be:|ε|≤δ):
 |tf s ((a0+ε)*t)-trigPoly s 4 (a0*t) (ε*t)|≤((55/100)*δ)^5/120:=by
 apply (source_series s 4 a0 t ε).trans
 simp only[Nat.factorial, Nat.reduceAdd,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat,abs_mul]
 have z:|ε| * |t|≤55/100*δ:=by
   rw[mul_comm (55/100:ℝ)];exact mul_le_mul be bt (abs_nonneg _) ((abs_nonneg _).trans be)
 have p:=pow_le_pow_left₀ (mul_nonneg (abs_nonneg _) (abs_nonneg _)) z 5
 norm_num at *;linarith only[p]
end
end SphericalDesigns.Construction.BoxFFT.Param
