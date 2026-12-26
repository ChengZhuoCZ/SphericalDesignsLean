import SphericalDesigns.LatitudeNullPhysicalTail
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
open Real Complex Set
noncomputable section
/-- The two true compact window components have zero action at every desired
frequency.  On the open transition support the only allowed coset is k=0;
the function vanishes at both support endpoints. Note the swapped tag. -/
theorem true_null{a x:ℝ}(trans:1<a*(1-1/20))(k:ℤ)(wanted:|a*(x+k)|≤1):
 linFrequency (1/2) (a*(x+k)) (compactPulse false a x) (compactPulse true a x)=0:=by
 by_cases hs:x∈Ioc (-D) D
 · have lo:-(1/20:ℝ)<x:=hs.1;have hi:x≤1/20:=hs.2
   have ap:0<a:=by linarith
   obtain ⟨L,U⟩:=abs_le.mp wanted
   have z:k=0:=by
    rcases lt_trichotomy k 0 with n|n|n
    · have v:(k:ℝ)≤ -1:=by exact_mod_cast (show k≤ -1 by omega)
      have f:=mul_le_mul_of_nonneg_left (show x+k≤ -(1-1/20:ℝ) by linarith) ap.le
      linarith
    · exact n
    · have v:(1:ℝ)≤k:=by exact_mod_cast (show 1≤k by omega)
      have f:=mul_le_mul_of_nonneg_left (show 1-1/20≤x+(k:ℝ) by linarith) ap.le
      linarith
   subst k;simp only[compactPulse,if_pos hs,linFrequency,Int.cast_zero,add_zero,rawPulse,ite_true,Bool.false_eq_true,ite_false]
   rw[show (1/2:ℝ)*(a*x)=a/2*x by ring,show ((1/2:ℝ):ℂ)=1/2 by norm_num];ring
 · simp[compactPulse,hs,linFrequency]
#print axioms true_null
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
