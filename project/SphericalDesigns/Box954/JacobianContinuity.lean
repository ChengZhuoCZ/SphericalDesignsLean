import SphericalDesigns.Box954.ContinuityLemmas
import SphericalDesigns.Box954.MotionContinuity
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped InnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 850000
lemma jac_cont:Continuous chartJ:=by
 have localContinuous(w:allowedMotion)(i:CloudVertex):Continuous (fun q:chartCell=>linearNode q i w):=by
  have dc:Continuous (fun q:chartCell=>trueLinear 953 (originalSeed q i)):=
   ((smooth_rows 953).continuous_fderiv (by norm_num)).comp (seed_continuous i)
  exact dc.clm_apply (vel_continuous continuous_id continuous_const i)
 exact forFamily 953 linearNode localContinuous
#print axioms jac_cont
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
