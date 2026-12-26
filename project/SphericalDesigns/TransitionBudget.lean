import SphericalDesigns.Bounds
import Mathlib.Data.Real.Sqrt
namespace SphericalDesigns.Construction.Transition
/-- Strict one-sided per-mode limits for the six leading columns in the new
parameters. Kept separate from the matrix residual proof and the norm proof. -/
def dualLimits : Fin 6 → ℚ := ![(8400:ℚ)/10^8,2903500/10^8,1750300/10^8,204830/10^8,56090/10^8,16570/10^8]
private lemma sum_sq_exact : (∑i:Fin 6,(dualLimits i)^2)<(3398/100000:ℚ)^2:=by
  norm_num [Fin.sum_univ_succ,dualLimits]

/-- No .03395 premise: outward-rounded columns give .03398 directly, and
the inactive-order and Taylor terms can use the remaining margin to .034. -/
theorem six_column_bound (c:Fin 6→ℝ)(H:∀i,|c i|≤(dualLimits i:ℝ)):
   Real.sqrt (∑i,(c i)^2)<3398/100000:=by
  have a:(∑i:Fin 6,(c i)^2)≤∑i:Fin 6,((dualLimits i:ℝ))^2:=by
    apply Finset.sum_le_sum;intro i _
    simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg (c i)) ((abs_nonneg (c i)).trans (H i))).mpr (H i)
  have j:(∑i:Fin 6,((dualLimits i:ℝ))^2)<(3398/100000:ℝ)^2:=by
    norm_num [Fin.sum_univ_succ, dualLimits]
  exact (Real.sqrt_lt' (by norm_num)).mpr (a.trans_lt j)

theorem six_plus_taylor {c:ℝ}(h:c≤3398/100000):
    c + 100*(1/10^12)/Real.sqrt (17/10000) < 34/1000:=by
  have lo:(4/100:ℝ)<Real.sqrt (17/10000):=(Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have d:0<Real.sqrt (17/10000:ℝ):=by positivity
  have h1:(100*(1/10^12:ℝ))/Real.sqrt (17/10000)<2/100000:=by
    apply (div_lt_iff₀ d).mpr
    linarith
  linarith

/-- Strict final image radius and separation from the allowed movement ball,
not just a rounded plot or sampled pass. -/
theorem final_image_radius {c:ℝ}(h:c≤34/1000):
    c + (0.0001+(Real.sqrt 3/8)*0.085^2)/Real.sqrt 0.0017 < 0.07437 ∧
    (0.07437:ℝ) < 0.085:=by
  constructor
  · apply (add_le_add_right h _).trans_lt
    simpa only [show (34/1000:ℝ)=0.034 by norm_num] using SphericalDesigns.uniform_motion_margin
  · norm_num
end SphericalDesigns.Construction.Transition
