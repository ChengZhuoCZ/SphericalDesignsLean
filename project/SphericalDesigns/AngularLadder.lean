import SphericalDesigns.LegendreODE
import Mathlib.Analysis.Complex.RealDeriv
namespace SphericalDesigns.Polar
open Polynomial
open scoped Polynomial
noncomputable section

/-- Solid angular modes with no square-root coordinate singularity on the axis.
u=x+iy or x−iy, z real on a sphere, but polynomial identities hold over ℂ. -/
def solidMode (l m:ℕ) (u z:ℂ) : ℂ := u^m * (legD m l).eval z

def downCoeff (l m:ℕ) : ℂ := ((l:ℂ)-m)*((l:ℂ)+m+1)

/-- Lie-algebraic "ladder" for simultaneous real y-axis rotation, retaining
both signs of the longitude coordinate. It is valid at the poles and at zeros
of the associated Legendre polynomial because there are no divisions by u,z. -/
lemma solid_step (l m:ℕ) (u v z : ℂ) (sphere:u*v=1-z^2) :
  (m+1:ℂ)*u^m*z*(legD (m+1) (l+1)).eval z -
    u^(m+1)*((u+v)/2)*(legD (m+2) (l+1)).eval z =
  (-solidMode (l+1) (m+2) u z + downCoeff (l+1) m*solidMode (l+1) m u z)/2 := by
  have h := congrArg (fun P : ℂ[X] => P.eval z) (degreeODE l m)
  simp only [eval_mul,eval_sub,eval_add,eval_pow,eval_C,eval_X,eval_one,eval_zero] at h
  unfold solidMode downCoeff
  push_cast
  linear_combination -(u^m)/2*h - (u^m)*(legD (m+2) (l+1)).eval z/2*sphere

/-- A true chain derivative along any chart curve u'=z, z'=−(u+v)/2.
Both the positive and conjugate modes satisfy this same equation. -/
theorem solid_deriv_succ {u z:ℝ→ℂ} (v:ℂ) (r:ℝ) (l m:ℕ)
    (hu:HasDerivAt u (z r) r) (hz:HasDerivAt z (-(u r+v)/2) r)
    (sphere:u r*v=1-(z r)^2) :
    HasDerivAt (fun s=>solidMode (l+1) (m+1) (u s) (z s))
      ((-solidMode (l+1) (m+2) (u r) (z r)+downCoeff (l+1) m*solidMode (l+1) m (u r) (z r))/2) r := by
  have hh := (hu.fun_pow (m+1)).mul (((legD (m+1) (l+1)).hasDerivAt (z r)).comp r hz)
  convert hh using 1
  simp [Function.comp_def,df_legD,solidMode]
  have A := solid_step l m (u r) v (z r) sphere
  unfold solidMode at A
  linear_combination -A

theorem solid_deriv_zero {u v z:ℝ→ℂ} (r:ℝ) (l:ℕ)
    (hz:HasDerivAt z (-(u r+v r)/2) r) :
    HasDerivAt (fun s=>solidMode l 0 (u s) (z s))
      ((-solidMode l 1 (u r) (z r)-solidMode l 1 (v r) (z r))/2) r := by
  have hh := ((legD 0 l).hasDerivAt (z r)).comp r hz
  convert hh using 1
  · funext s;simp [solidMode,Function.comp_def]
  · simp [solidMode,df_legD];ring

end
end SphericalDesigns.Polar
