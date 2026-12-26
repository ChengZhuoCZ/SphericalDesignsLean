import SphericalDesigns.HarmonicResidual
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev
open Polynomial Finset MeasureTheory
open scoped Polynomial
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 700000
/-- The relation 2XT_k=T_{k+1}+T_{k-1} replaces a potentially ill-conditioned
matrix inversion. The full test space, and exactly its original degree, are retained. -/
lemma cosine_power (D:ℂ[X] →ₗ[ℂ] ℂ){t:ℕ}
 (zero:∀k:ℤ,k.natAbs≤t→D (Chebyshev.T ℂ k)=0):
 ∀(n:ℕ)(k:ℤ),n+k.natAbs≤t→D (X^n*Chebyshev.T ℂ k)=0:=by
 intro n;induction n with
 | zero=>intro k hk;simpa using zero k (by simpa using hk)
 | succ n ih=>
   intro k h
   have up:(k+1).natAbs≤k.natAbs+1:=Int.natAbs_add_le .. 
   have dn:(k-1).natAbs≤k.natAbs+1:=by simpa only[sub_eq_add_neg,Int.natAbs_neg,Int.natAbs_one] using Int.natAbs_add_le k (-1)
   have hu:=ih (k+1) (by omega)
   have hd:=ih (k-1) (by omega)
   have step:(2:ℂ) • (X^(n+1)*Chebyshev.T ℂ k)=
     (X^n*Chebyshev.T ℂ (k+1))+(X^n*Chebyshev.T ℂ (k-1)):=by
     rw[smul_eq_C_mul,Chebyshev.T_add_one,show C (2:ℂ)=(2:ℂ[X]) by exact map_ofNat (Polynomial.C : ℂ →+* ℂ[X]) 2];ring
   have hD:=congrArg D step
   rw[map_smul,map_add,hu,hd] at hD
   simpa only[smul_eq_mul,zero_add,mul_eq_zero,OfNat.ofNat_ne_zero, false_or] using hD
lemma cosine_polynomial (D:ℂ[X] →ₗ[ℂ] ℂ){t:ℕ}
 (zero:∀k:ℤ,k.natAbs≤t→D (Chebyshev.T ℂ k)=0)
 (P:ℂ[X])(h:P.natDegree≤t):D P=0:=by
 have hx(n:ℕ)(hn:n≤t):D (X^n)=0:=by
  simpa using cosine_power D zero n 0 (by simpa using hn)
 have E:=congrArg D P.as_sum_range_C_mul_X_pow
 simp only[map_sum,←smul_eq_C_mul,map_smul,smul_eq_mul] at E
 refine E.trans (sum_eq_zero ?_)
 intro i hi;rw[hx i (by have:=mem_range.mp hi;omega),mul_zero]
lemma sphere_cosine_eval (k:ℤ)(p:Sphere2):
 (aeval (coord 2) (Chebyshev.T ℂ k)) p =
   ((Real.cos ((k:ℝ)*Real.arccos (coordinate 2 p)):ℝ):ℂ):=by
 have h:=coords_sq p
 have h1:(coordinate 2 p)^2≤1:=by linarith only[h,sq_nonneg (coordinate 0 p),sq_nonneg (coordinate 1 p)]
 have ineq: -1≤coordinate 2 p ∧ coordinate 2 p≤1:=by constructor <;> nlinarith only[h1,sq_nonneg (coordinate 2 p+1),sq_nonneg (coordinate 2 p-1)]
 rw[eval_at_latitude,←Chebyshev.T_real_cos,Chebyshev.complex_ofReal_eval_T,Real.cos_arccos ineq.1 ineq.2];rfl
/-- When the cosine tests of the actual numbered cloud integrate correctly,
no additional zonal spherical-harmonic condition is needed. -/
theorem zonal_of_cosines {n t:ℕ}(nodes:Fin n→Sphere2)
 (tests:∀k:ℤ,k.natAbs≤t→
   (∑i, Real.cos ((k:ℝ)*Real.arccos (coordinate 2 (nodes i))))=
    (n:ℝ)*(∫p:Sphere2, Real.cos ((k:ℝ)*Real.arccos (coordinate 2 p)) ∂normalizedArea))
 (hn:0<n)(l:ℕ)(hl:0<l)(ht:l≤t):
 harmonicResidual nodes 0 l=0:=by
 let D:ℂ[X] →ₗ[ℂ] ℂ:=(discrepancy nodes).comp (aeval (coord 2)).toLinearMap
 have hz(k:ℤ)(hk:k.natAbs≤t):D (Chebyshev.T ℂ k)=0:=by
  change (n:ℂ)⁻¹*(∑i,(aeval (coord 2) (Chebyshev.T ℂ k)) (nodes i)) - (∫p:Sphere2,(aeval (coord 2) (Chebyshev.T ℂ k)) p ∂normalizedArea)=0
  simp only[sphere_cosine_eval,←Complex.ofReal_sum,integral_complex_ofReal,tests k hk]
  push_cast;field_simp [Nat.ne_of_gt hn] <;>ring
 have he:=cosine_polynomial D hz (legendre l) ((legendre_degree l).le.trans ht)
 change (n:ℂ)⁻¹*∑i,(aeval (coord 2) (legendre l)) (nodes i) -
   (∫p:Sphere2, (aeval (coord 2) (legendre l)) p ∂normalizedArea)=0 at he
 simp_rw[eval_at_latitude] at he
 obtain ⟨s,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hl)
 rw[legendre_zero_mean,sub_zero] at he
 have sz:=(mul_eq_zero.mp he).resolve_left (inv_ne_zero (Nat.cast_ne_zero.mpr (Nat.ne_of_gt hn)))
 simp only[harmonicResidual,measuredMode,modeFun,pow_zero,one_mul,associated_zonal,eval_at_latitude,
  ←Finset.mul_sum,sz,mul_zero]
#print axioms zonal_of_cosines
end
end SphericalDesigns.Polar
