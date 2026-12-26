import SphericalDesigns.LatitudeSmoothStep
namespace SphericalDesigns.Construction.Latitude
open Real Set MeasureTheory
noncomputable section
def betaDensity (x:ℝ):ℝ:=16224936*x^11*(1-x)^11
lemma pref_deriv (x:ℝ):HasDerivAt pref (betaDensity x) x:=by
  have h0:=(((hasDerivAt_id x).pow 12).const_mul (1352078:ℝ))
  have h1:=(((hasDerivAt_id x).pow 13).const_mul (-13728792:ℝ))
  have h2:=(((hasDerivAt_id x).pow 14).const_mul (63740820:ℝ))
  have h3:=(((hasDerivAt_id x).pow 15).const_mul (-178474296:ℝ))
  have h4:=(((hasDerivAt_id x).pow 16).const_mul (334639305:ℝ))
  have h5:=(((hasDerivAt_id x).pow 17).const_mul (-440936496:ℝ))
  have h6:=(((hasDerivAt_id x).pow 18).const_mul (416440024:ℝ))
  have h7:=(((hasDerivAt_id x).pow 19).const_mul (-281801520:ℝ))
  have h8:=(((hasDerivAt_id x).pow 20).const_mul (133855722:ℝ))
  have h9:=(((hasDerivAt_id x).pow 21).const_mul (-42493880:ℝ))
  have h10:=(((hasDerivAt_id x).pow 22).const_mul (8112468:ℝ))
  have h11:=(((hasDerivAt_id x).pow 23).const_mul (-705432:ℝ))
  have hh:=(((((((((((h0.add h1).add h2).add h3).add h4).add h5).add h6).add h7).add h8).add h9).add h10).add h11)
  convert hh using 1
  · ext y;unfold pref Q;dsimp;ring
  · unfold betaDensity;norm_num;ring

/-- The polynomial representation really is the normalized integral in the
article, not an arbitrary smooth interpolation. -/
theorem pref_is_beta (x:ℝ):pref x=∫t in 0..x,betaDensity t:=by
  have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=x) (fun u _=>pref_deriv u)
    (Continuous.intervalIntegrable (show Continuous betaDensity by unfold betaDensity;fun_prop) ..)
  simpa[pref] using h.symm
lemma step_range (x:ℝ):0≤step x ∧ step x≤1:=by
  by_cases l:0≤x
  · by_cases h:x≤1
    · have a:0≤pref x:=by
        rw[pref_is_beta];apply intervalIntegral.integral_nonneg l;intro u hu
        exact mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hu.1 _)) (pow_nonneg (by linarith[hu.2]) _)
      have b:0≤pref (1-x):=by
        rw[pref_is_beta];apply intervalIntegral.integral_nonneg (by linarith);intro u hu
        exact mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hu.1 _)) (pow_nonneg (by linarith[hu.2]) _)
      rw[step_middle l h];exact ⟨a,by linarith[complement x]⟩
    · simp[step_after (le_of_not_ge h)]
  · simp[step_before (le_of_not_ge l)]

def blend (x:ℝ):ℝ:=step (10*x+1/2)
lemma blend_low {x:ℝ}(h:x≤ -(1/20)):blend x=0:=step_before (by linarith)
lemma blend_high {x:ℝ}(h:1/20≤x):blend x=1:=step_after (by linarith)
theorem blend_smooth :ContDiff ℝ 11 blend:=by
  have a:ContDiff ℝ 11 (fun x:ℝ=>10*x+1/2):=by fun_prop
  exact smooth_step.comp a
theorem blend_value (x:ℝ)(h:x∈Icc (-(1/20):ℝ) (1/20)):
    blend x=∫t in 0..(10*x+1/2),betaDensity t:=by
  rw[blend,step_middle (by linarith[h.1]) (by linarith[h.2]),pref_is_beta]
theorem complement_blend (x:ℝ):blend (-x)=1-blend x:=by
  by_cases l:x≤ -(1/20)
  · rw[blend_low l,blend_high (by linarith)];ring
  by_cases h:1/20≤x
  · rw[blend_high h,blend_low (by linarith)];ring
  change step (10*(-x)+1/2)=1-step (10*x+1/2)
  rw[step_middle (by linarith) (by linarith),step_middle (by linarith) (by linarith)]
  have e:=complement (10*x+1/2);rw[show 1-(10*x+1/2)=10*(-x)+1/2 by ring] at e;linarith
end
end SphericalDesigns.Construction.Latitude
