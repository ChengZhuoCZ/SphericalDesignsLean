import SphericalDesigns.Box954.ExactRingTest
import SphericalDesigns.FourierInverse
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
lemma origin_frequency {j:Fin 504}(P:AtSite j)(u:ℝ):
 (siteMass j:ℂ)*linOffset P (I*(u:ℂ))=(siteMass j:ℂ)*(Real.cos (hR*u):ℂ)+
  I*(u:ℂ)*linFrequency hR u ((siteMass j*siteZ j P.X:ℝ):ℂ)
      ((siteMass j*siteV j P.X P.Y:ℝ):ℂ):=by
 have hpos:exp (I*(u:ℂ)*(hR:ℂ))=(Real.cos (hR*u):ℂ)+(Real.sin (hR*u):ℂ)*I:=by
  rw[show I*(u:ℂ)*(hR:ℂ)=((hR*u:ℝ):ℂ)*I by push_cast;ring,Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin]
 have hneg:exp (I*(u:ℂ)*(-(hR:ℂ)))=(Real.cos (hR*u):ℂ)-(Real.sin (hR*u):ℂ)*I:=by
  rw[show I*(u:ℂ)*(-(hR:ℂ))=((- (hR*u):ℝ):ℂ)*I by push_cast;ring,
   Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin,Real.cos_neg,Real.sin_neg];push_cast;ring
 unfold linOffset;dsimp only;rw[hpos,hneg];unfold linFrequency
 push_cast
 rw[show ((hR:ℝ):ℂ)=1/2 by norm_num[hR]]
 ring
#print axioms origin_frequency
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
