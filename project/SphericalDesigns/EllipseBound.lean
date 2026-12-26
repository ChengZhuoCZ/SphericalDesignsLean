import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic
namespace SphericalDesigns.Polar
open Real
noncomputable section
/-- Ellipse multiplier written without logarithms or inverse hyperbolic
functions. The loss from replacing the spectral fraction x by 1 costs
only one out of the two powers x², including x=1. -/
theorem ellipse_fraction {x u r:ℝ}(xp:0<x)(xl:x≤1)(up:0<u)(rp:0<r)(large:2≤u*r):
 x^2*exp ((r-x^2/r)/u) / r^2 ≤ x*(exp ((r-1/r)/u)/r^2):=by
 have den:0<u*r:=mul_pos up rp
 have cmp:(1-x^2)/(u*r)≤1-x:=by
   apply (div_le_iff₀ den).mpr
   nlinarith only[sq_nonneg (1-x),mul_nonneg (sub_nonneg.mpr xl) (sub_nonneg.mpr large)]
 have e:x*exp ((1-x^2)/(u*r))≤1:=by
   have h1:=Real.exp_le_exp.mpr cmp
   have h2:x≤exp (-(1-x)):=by linarith only[Real.add_one_le_exp (-(1-x))]
   calc x * exp ((1-x^2)/(u*r)) ≤ exp (-(1-x))*exp (1-x):=
            mul_le_mul h2 h1 (exp_pos _).le (exp_pos _).le
        _=1:=by rw[←exp_add,neg_add_cancel,exp_zero]
 have h:(r-x^2/r)/u=(r-1/r)/u+(1-x^2)/(u*r):=by field_simp;ring
 rw[h,exp_add]
 have :=mul_le_mul_of_nonneg_left e (show 0≤x*exp ((r-1/r)/u)/r^2 by positivity)
 linarith only[show x^2*(exp ((r-1/r)/u)*exp ((1-x^2)/(u*r)))/r^2 =
        (x*exp ((r-1/r)/u)/r^2)*(x*exp ((1-x^2)/(u*r))) by ring,
        this,show x*(exp ((r-1/r)/u)/r^2)=x*exp ((r-1/r)/u)/r^2 by ring]
#print axioms ellipse_fraction
end
end SphericalDesigns.Polar
