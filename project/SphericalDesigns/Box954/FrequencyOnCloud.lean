import SphericalDesigns.Box954.ActualAngles954
import SphericalDesigns.Box954.OriginFrequency954
import SphericalDesigns.FourierInverse
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
/-- The transcript tests precisely the numbered, actually moved points.
The far (southern) offsets, including the pointwise nonlinear changes,
enter with the opposite sign, while the phase contains the global latitude. -/
theorem cloud_exp(q:chartCell)(V:(j:Fin 504)→LocalDirections j)(u:ℝ):
 (∑i:CloudVertex,exp (I*(u:ℂ)*((954*Real.arccos ((actualPoint q V i).val 2):ℝ):ℂ)))=
 ∑j:Fin 504, exp (I*(u:ℂ)*(chartBase j:ℂ))*
   expOffset (canonSite q phaseA phaseB j (V j)) (I*(u:ℂ)*(localSourceSign j:ℂ)):=by
 rw[Fintype.sum_sigma]
 apply sum_congr rfl;intro j _
 simp_rw[actual_angle]
 have e(i:VertexAt j):exp (I*(u:ℂ)*((chartBase j+localSourceSign j*(globalOffset q j i+canonDelta q V j i):ℝ):ℂ))=
  exp (I*(u:ℂ)*(chartBase j:ℂ))*exp ((I*(u:ℂ)*(localSourceSign j:ℂ))*((globalOffset q j i+canonDelta q V j i:ℝ):ℂ)):=by
  rw[←Complex.exp_add];congr 1;push_cast;ring
 simp_rw[e];rw[←Finset.mul_sum,Fintype.sum_sum_type];rfl
#print axioms cloud_exp
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
