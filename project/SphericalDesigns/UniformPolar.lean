import SphericalDesigns.UniformSinc
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds
namespace SphericalDesigns.Construction.PolarSampling
noncomputable section
open Set Real MeasureTheory
set_option exponentiation.threshold 2048
def lowerWeight (s:ℝ):ℝ:=s*(1-(s/1000)^2/4)
def capRatio (p:ℕ)(s:ℝ):ℝ:=4*s^(2*p+1)/((157/50)*((2*p:ℕ)+1)*(p.factorial:ℝ)^2)
def weight (L y:ℝ):ℝ:=L*sin (y/L)

/-- No sine monotonicity over an entire semicircle is assumed: reflect at the
equator first. The weight estimate at s uses the cubic sine bound uniformly
in L rather than replacing L by 1000 inside a nonmonotone expression. -/
lemma middle_weight {L s y:ℝ}(hL:1000≤L)(hs:0<s)(hs':s≤1000)(hy:s≤y)(hz:y≤π*L-s):
    lowerWeight s≤weight L y:=by
  have l:0<L:=by linarith
  have su:0<s/L:=by positivity
  have su':s/L≤1:=by rw[div_le_one l];linarith
  have sl:s/L≤s/1000:=div_le_div_of_nonneg_left hs.le (by norm_num) hL
  have hmin:sin (s/L)≤sin (y/L):=by
    by_cases eq:y/L≤π/2
    · exact sin_le_sin_of_le_of_le_pi_div_two (by linarith[pi_pos]) eq (div_le_div_of_nonneg_right hy l.le)
    · rw[←sin_pi_sub (y/L)]
      have b:s/L≤π-y/L:=by
        rw[le_sub_iff_add_le,←add_div,div_le_iff₀ l];linarith
      exact sin_le_sin_of_le_of_le_pi_div_two (by linarith [pi_pos]) (by linarith) b
  have hc:=sin_gt_sub_cube su su'
  have sr:0≤(s/1000)^2-(s/L)^2:=sub_nonneg.mpr (sq_le_sq₀ su.le (by positivity) |>.mpr sl)
  have v:s=L*(s/L):=by field_simp
  have eqn:L*(s/L-(s/L)^3/4)=s*(1-(s/L)^2/4):=by linear_combination (1-(s/L)^2/4)*(-v)
  dsimp[lowerWeight,weight]
  nlinarith [mul_nonneg hs.le sr,mul_le_mul_of_nonneg_left (hc.le.trans hmin) l.le]

/-- Integrate the pointwise Taylor estimate on a polar cap; the factor
1/(2p+1) is retained even at order 0. -/
lemma single_cap (p:ℕ){s B:ℝ}{f:ℝ→ℝ}(hs:0≤s)(hf:Continuous f)
    (cap:∀x∈Icc 0 s, f x≤B*x^(2*p)):
    (∫x in 0..s,f x)≤ B*s^(2*p+1)/((2*p:ℕ)+1):=by
  have h:=intervalIntegral.integral_mono_on (μ:=volume) hs (hf.intervalIntegrable ..)
      ((continuous_const.mul (continuous_id.pow _)).intervalIntegrable ..) cap
  simp only [id_eq,intervalIntegral.integral_const_mul,integral_pow] at h
  simpa [mul_div_assoc] using h

/-- Uniform p.20 constants, proved using an exact rational lower 3.14 for π
and the cubic lower for sine. -/
theorem acceptance_table :
    1≤(1-capRatio 0 (3/10))*lowerWeight (3/10)*(55/10) ∧
    1≤(1-capRatio 10 3)*lowerWeight 3*(34/100) ∧
    1≤(1-capRatio 66 20)*lowerWeight 20*(51/1000) ∧
    1≤(1-capRatio 190 60)*lowerWeight 60*(17/1000):=by
  norm_num [capRatio,lowerWeight,Nat.factorial]

end
end SphericalDesigns.Construction.PolarSampling
