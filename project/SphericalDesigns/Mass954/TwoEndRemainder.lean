import SphericalDesigns.SourceSolve954.PhysicalAnchors
namespace SphericalDesigns.Construction.Latitude.Kernel.PoleNormalization
open Real
noncomputable section
set_option maxHeartbeats 650000
/-- These are the *two different* scalar correction amplitudes for arbitrary
north and south endpoint data. No assertion of equality of those data. -/
def inverseAmp(d b U V:ℝ):ℝ:=(d*U-b*V)/(d^2-b^2)
lemma positive_gap{d b:ℝ}(h:|b|<d):0<d^2-b^2:=by
 have x:=mul_pos (sub_pos.mpr h) (show 0<d+|b| by linarith[abs_nonneg b])
 nlinarith only[x,sq_abs b]
theorem amp_bound {d b U V R:ℝ}(h:|b|<d)(l:|U|≤R)(r:|V|≤R):
 |inverseAmp d b U V|≤R/(d-|b|):=by
 have p:=positive_gap h
 have dp:0<d:=(abs_nonneg _).trans_lt h
 have e:= abs_sub (d*U) (b*V)
 rw[abs_mul,abs_mul,abs_of_pos dp] at e
 have f:|d*U-b*V|≤(d+|b|)*R:=by
  rw[add_mul];exact e.trans (add_le_add (mul_le_mul_of_nonneg_left l dp.le) (mul_le_mul_of_nonneg_left r (abs_nonneg b)))
 unfold inverseAmp;rw[abs_div,abs_of_pos p]
 rw [le_div_iff₀ (sub_pos.mpr h),div_mul_eq_mul_div,div_le_iff₀ p]
 have eq:(d+|b|)*R*(d-|b|)=R*(d^2-b^2):=by calc
  _ = R*(d^2-|b|^2) := by ring
  _ = _ := by rw[sq_abs]
 rw[←eq];exact mul_le_mul_of_nonneg_right f (sub_pos.mpr h).le

lemma patch_amplitudes{d b:ℝ}(h:|b|<d)(x y U V:ℝ):
 patch d b x y U V = x*inverseAmp d b U V + y*inverseAmp d b V U:=by
 have dh:0<d:=(abs_nonneg _).trans_lt h
 have ch:|b|<|d|:=by rwa[abs_of_pos dh]
 have nz:=den_ne ch
 unfold patch remote direct inverseAmp
 field_simp [nz,(positive_gap h).ne',dh.ne'];ring

/-- Signed recentering bound for the *full* 2x2 interpolation. In particular the
uncertain far-pole datum is not set to zero or identified with the near datum. -/
theorem after_two_endpoints {d b x y μ U V l r R:ℝ}(h:|b|<d)
 (cu:|U|≤R)(cv:|V|≤R)(cl:|x-μ*d|≤l)(cr:|y-μ*b|≤r):
 |patch d b x y U V-μ*U| ≤ (l+r)*(R/(d-|b|)):=by
 have dh:0<d:=(abs_nonneg _).trans_lt h
 have dc:|b|<|d|:=by rwa[abs_of_pos dh]
 have t:= (two_endpoints dc U V).1
 rw[patch_amplitudes h] at t ⊢
 rw[show x*inverseAmp d b U V+y*inverseAmp d b V U-μ*U
     =(x-μ*d)*inverseAmp d b U V+(y-μ*b)*inverseAmp d b V U by
       linear_combination μ*t]
 apply (abs_add_le ..).trans
 rw[abs_mul,abs_mul,add_mul]
 exact add_le_add (mul_le_mul cl (amp_bound h cu cv) (abs_nonneg _) ((abs_nonneg _).trans cl))
    (mul_le_mul cr (amp_bound h cv cu) (abs_nonneg _) ((abs_nonneg _).trans cr))
#print axioms after_two_endpoints
end
end SphericalDesigns.Construction.Latitude.Kernel.PoleNormalization
