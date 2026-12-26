import SphericalDesigns.Mass954.PolarDiscrepancy
import SphericalDesigns.LatitudeReflectionCosine
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex Finset Kernel Kernel.Characteristic.Wide.PolarGrid
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 600000
lemma phase_parity(k:ℤ)(x:ℝ):
 Complex.exp (I*(((k:ℝ)*π-x:ℝ):ℂ))=
  (((-1:ℝ)^k:ℝ):ℂ)*conj (Complex.exp (I*(x:ℂ))):=by
 rw[←Complex.exp_conj,show I*(((k:ℝ)*π-x:ℝ):ℂ)=(k:ℂ)*((π:ℂ)*I)+ -(I*(x:ℂ)) by push_cast;ring,
  Complex.exp_add,Complex.exp_int_mul,Complex.exp_pi_mul_I]
 simp only[Complex.ofReal_zpow,Complex.ofReal_neg,Complex.ofReal_one,map_mul,Complex.conj_I,Complex.conj_ofReal,neg_mul]
def physicalAngle(j:ℤ):ℝ:=((j:ℝ)+3/4)*(2*π/1009)
lemma mirror_angle(j:ℤ):physicalAngle (503-j)=π-physicalAngle j:=by
 unfold physicalAngle;push_cast;ring
/-- The TRUE physical reflection is 503-j. The central 505th exterior
index is not used as a new mirror center. The signed X coordinate changes
and the signed Y coordinate does not. -/
theorem correct_mirror(k j:ℤ)(X Y:ℝ):
 let u:ℝ:=(k:ℝ)/954
 (Complex.exp (I*(((k:ℝ)*physicalAngle (503-j):ℝ):ℂ))*
   ((I*(u:ℂ))*linFrequency (1/2) u ((-X:ℝ):ℂ) (Y:ℂ))).re=
 ((-1:ℝ)^k)*
 (Complex.exp (I*(((k:ℝ)*physicalAngle j:ℝ):ℂ))*
   ((I*(u:ℂ))*linFrequency (1/2) u (X:ℂ) (Y:ℂ))).re:=by
 dsimp only
 rw[mirror_angle,mul_sub,phase_parity]
 have e(r u:ℝ):linFrequency r u ((-X:ℝ):ℂ) (Y:ℂ)=reflected r u (X:ℂ) (Y:ℂ):=by
  unfold reflected linFrequency;push_cast;ring
 rw[e,←reflect_lin, mul_assoc,←map_mul,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,Complex.conj_re]
/-- Full nominal target: the two actual pole actions are added with the
observable's true parity. At k=±1 the smooth singles are harmless; the
singular displayed quotient was never substituted. -/
theorem nominal_plus_poles{k:ℤ}(band:-953≤k∧k≤953):
 preliminary954 k+((polarAction k).re+(-1:ℝ)^k*(polarAction k).re)=954^2*
  (∫p:SphericalDesigns.Sphere2,Real.cos ((k:ℝ)*Real.arccos (SphericalDesigns.coordinate 2 p)) ∂SphericalDesigns.normalizedArea):=by
 by_cases e:Even k
 · by_cases z:k=0
   · subst k
     rw[show polarAction 0=0 by simp[polarAction]]
     have p:=true_nominal_even (k:=0) (by decide) band
     have ha:H0*(1/(954:ℝ))=π/2018:=by norm_num[H0,winH];ring
     have zero:rawD 954 H0 (1/954) 0=0:=
      PolarSinc.raw_zero (by norm_num) (ha ▸ (Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith only[Real.pi_pos])).ne')
     simp only[Int.cast_zero,zero_div,zero] at p
     rw[SphericalDesigns.Polar.angular_area]
     simp only[Complex.zero_re,mul_zero,zero_add,add_zero]
     linarith only[p]
   · rw[e.neg_one_zpow];simpa only[one_mul,two_mul] using even_polar_identity e z band
 · have o:=Int.not_even_iff_odd.mp e
   rw[o.neg_one_zpow,true_nominal_odd o band,SphericalDesigns.Polar.angular_target,if_neg e];ring
#print axioms correct_mirror
#print axioms nominal_plus_poles
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
