import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
namespace SphereCert.Support
open Polynomial

/-- The (common) base-order radial polynomial for m=b+2k. This changes basis;
it does not presume any candidate nodes. -/
noncomputable def radialLift (k:ℕ) (p:ℝ[X]):ℝ[X]:=(1-X^2)^k*p

theorem radialLift_eval (b k:ℕ) (p:ℝ[X]) (t:ℝ) :
    (Real.sin t)^(b+2*k)*p.eval (Real.cos t)=
    (Real.sin t)^b*(radialLift k p).eval (Real.cos t) := by
  rw[radialLift,Polynomial.eval_mul,Polynomial.eval_pow,Polynomial.eval_sub,
     Polynomial.eval_one,Polynomial.eval_pow,Polynomial.eval_X]
  have h:(Real.sin t)^2=1-(Real.cos t)^2 := by linarith [Real.sin_sq_add_cos_sq t]
  rw[pow_add,pow_mul,h];ring

theorem radialLift_degree (t b k:ℕ) (ht:b+2*k≤t) (p:ℝ[X])
    (hp:p.natDegree≤t-(b+2*k)) : (radialLift k p).natDegree≤t-b := by
  have hsub:((1:ℝ[X])-X^2).natDegree≤2 := by
    apply (natDegree_sub_le _ _).trans
    norm_num
  have hpow:(((1:ℝ[X])-X^2)^k).natDegree≤2*k := by
    calc
      _ ≤ k*((1:ℝ[X])-X^2).natDegree := natDegree_pow_le
      _ ≤ k*2:=Nat.mul_le_mul_left _ hsub
      _ =2*k:=Nat.mul_comm _ _
  exact (natDegree_mul_le ..).trans (by omega)

/-- The circle-order subgroup only needs the endpoint quadratic-form tests.
The east rate and signed Gram may be negative; no positivity of H is assumed. -/
theorem affine_group_lower {z z₀ z₁ V H δ R:ℝ} (hz:z₀≤z) (hz':z≤z₁)
    (a:z₀*δ*R≤V+z₀*H) (b:z₁*δ*R≤V+z₁*H) : z*δ*R≤V+z*H := by
  by_cases h:0≤H-δ*R
  · nlinarith only [a,mul_nonneg (sub_nonneg.mpr hz) h]
  · nlinarith only [b,mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hz') (le_of_not_ge h)]

theorem native_norm_bound {V H R z:ℝ} (hV:0≤V) (unit:V+H≤R) (hz:1≤z) :
    V+z*H≤z*R := by
  nlinarith only [mul_nonneg (sub_nonneg.mpr hz) hV,
    mul_le_mul_of_nonneg_left unit (show 0≤z by linarith)]

theorem normalized_endpoint {z V H δ R:ℝ} (hz:0<z) :
    δ*R≤V/z+H ↔ z*δ*R≤V+z*H := by
  constructor
  · intro a
    have e:=mul_le_mul_of_nonneg_left a hz.le
    convert e using 1 <;> field_simp <;> ring
  · intro b
    apply (mul_le_mul_iff_right₀ hz).mp
    convert b using 1 <;> field_simp <;> ring
#print axioms radialLift_degree
#print axioms affine_group_lower
end SphereCert.Support
