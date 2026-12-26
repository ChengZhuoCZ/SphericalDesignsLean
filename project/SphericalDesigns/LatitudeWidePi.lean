import SphericalDesigns.LatitudeMomentPhysical
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real SphereCert.Support
noncomputable section
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1600000
def nπ:ℤ:=8112377246730971238862271351300894519161151600179265203591191037615230905373990498745523360926816815427566779727327576236
def center:ℚ:=(nπ:ℚ)/2^400
def sb:ZBox:=padOne (polyBox (2^480:ℤ) (ratCell (2^480) center) (fun j=>(trigSigns j).1) 140)
lemma bounds:3<(center:ℝ) ∧ (center:ℝ)<4:=by
 constructor
 · exact_mod_cast (show (3:ℚ)<center by decide +kernel)
 · exact_mod_cast (show center<(4:ℚ) by decide +kernel)
lemma sin_bound:|Real.sin (center:ℝ)|<1/(2^397:ℝ):=by
 have h:=verifiedTrig (a:=ratCell (2^480) center) (n:=140) (b:=2^480) (by decide) (ratCell_sound ..)
     (by linarith only[bounds.1]) bounds.2.le (by decide +kernel)
 have bound:|Real.sin (center:ℝ)-(0:ℤ)/(2^397:ℤ)|<1/((2^397:ℤ):ℝ):=
  center_exact (B:=(2^480:ℕ)) (q:=0) (R:=2^397) (a:=sb) (by norm_num) (by norm_num)
   h.1 (by decide +kernel) (by decide +kernel)
 simpa only[Int.cast_zero,zero_div,sub_zero,Int.cast_pow,Int.cast_ofNat] using bound
/-- 396 certified binary digits of pi from a rational candidate, one tiny-sine
certificate, coarse pi bounds and Jordan's inequality; no arbitrary-precision oracle. -/
theorem pi_close : |π-(center:ℝ)|≤1/(2^396:ℝ):=by
 have rc:=bounds
 have u:|π-(center:ℝ)|≤π/2:=abs_le.mpr ⟨by linarith only[rc.2,pi_gt_three],by linarith only[rc.1,pi_le_four]⟩
 have h:=Real.mul_abs_le_abs_sin u
 rw[Real.sin_pi_sub] at h
 have hx : |π-(center:ℝ)|≤ |Real.sin (center:ℝ)| * (π/2):=by
  have e:=mul_le_mul_of_nonneg_right h (show 0≤π/2 by positivity)
  convert e using 1;field_simp
 calc _ ≤ _:=hx
      _ ≤ (1/(2^397:ℝ))*2:=mul_le_mul sin_bound.le (by linarith only[pi_le_four]) (by positivity) (by norm_num)
      _ = _:=by norm_num
#print axioms pi_close
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
