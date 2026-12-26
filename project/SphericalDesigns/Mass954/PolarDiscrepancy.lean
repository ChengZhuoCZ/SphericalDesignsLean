import SphericalDesigns.Mass954.TrueNominal
import SphericalDesigns.PolarPhysicalGridBridge
import SphericalDesigns.LatitudeCosineArea
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex Finset Kernel.Characteristic.Wide Kernel.Characteristic.Wide.PolarGrid PolarSinc
noncomputable section
set_option maxHeartbeats 550000
def polarAction(k:ℤ):ℂ:=
 (I*((k:ℝ)/954:ℝ)*Complex.exp (3*I*(π:ℂ)*((k:ℂ)/1009)/2))*
 smoothG 954 (π/(2*α954)) α954 ((k:ℂ)/1009)
private lemma phase_cancel (x d u:ℝ)(h:u≠0):
 (I*(u:ℂ)*Complex.exp (3*I*(π:ℂ)*(x:ℂ)/2))*
   (I*thetaPhase (-(3/2)*π*x)*((d/u:ℝ):ℂ))= -(d:ℂ):=by
 have xx:thetaPhase (-(3/2)*π*x)=Complex.exp (-(3*I*(π:ℂ)*(x:ℂ)/2)):=by
  rw[show -(3*I*(π:ℂ)*(x:ℂ)/2)=((-(3/2)*π*x:ℝ):ℂ)*I by push_cast;ring,Complex.exp_mul_I]
  unfold thetaPhase;push_cast;ring
 rw[xx,Complex.exp_neg,Complex.ofReal_div]
 field_simp[Complex.exp_ne_zero,Complex.ofReal_ne_zero.mpr h];ring_nf;simp
/-- The polar analytic continuation corrects the actual even discrepancy,
without evaluating the undefined displayed quotient at the removable odd
frequencies ±1. The odd reflected pair cancels without any such evaluation. -/
theorem even_polar_value{k:ℤ}(ev:Even k)(nz:k≠0):
 polarAction k= -((rawD 954 H0 (1/954) ((k:ℝ)/954):ℝ):ℂ):=by
 have ax:α954*((k:ℝ)/1009)=(k:ℝ)/954:=by unfold α954;ring
 have ep:(k:ℝ)/954+1/954≠0:=by
  have a:k≠ -1:=by intro e;subst k;norm_num at ev
  intro e;apply a;exact_mod_cast (show (k:ℝ)= -1 by linarith)
 have em:(k:ℝ)/954-1/954≠0:=by
  have a:k≠1:=by intro e;subst k;norm_num at ev
  intro e;apply a;exact_mod_cast (show (k:ℝ)=1 by linarith)
 have g:=smooth_eq_physical 954 α954 ((k:ℝ)/1009) (by norm_num) alpha954params.1
     alpha954params.2.1 alpha954params.2.2.1 (ax ▸ ep) (ax ▸ em)
 have X:((k:ℝ)/1009)≠0:=div_ne_zero (Int.cast_ne_zero.mpr nz) (by norm_num)
 have us:((k:ℝ)/954)≠0:=div_ne_zero (Int.cast_ne_zero.mpr nz) (by norm_num)
 unfold polarAction
 push_cast at g
 rw[g,gRaw,if_neg X,ax]
 rw[show π/(2*α954)=H0 by norm_num[H0,winH,α954]]
 simpa only[Complex.ofReal_div,Complex.ofReal_intCast,Complex.ofReal_ofNat] using
   phase_cancel ((k:ℝ)/1009) (rawD 954 H0 (1/954) ((k:ℝ)/954)) ((k:ℝ)/954) us
lemma even_polar_identity{k:ℤ}(ev:Even k)(nz:k≠0)(band:-953≤k∧k≤953):
 preliminary954 k+2*(polarAction k).re=954^2*
  (∫p:SphericalDesigns.Sphere2,Real.cos ((k:ℝ)*Real.arccos (SphericalDesigns.coordinate 2 p)) ∂SphericalDesigns.normalizedArea):=by
 have A:=true_nominal_even ev band
 rw[even_polar_value ev nz,Complex.neg_re,Complex.ofReal_re,SphericalDesigns.Polar.angular_area]
 linarith only[A]
#print axioms even_polar_identity
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
