import SphericalDesigns.Box954.CanonicalDifferential
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 850000
theorem forFamily {T I:Type*}[TopologicalSpace T][Fintype I] (t:ℕ)
 (L:T→I→allowedMotion→ₗ[ℝ]FullRows t)
 (c:∀w i,Continuous (fun x=>L x i w)):Continuous (fun x=>(directionJ t (L x)).toContinuousLinearMap):=by
 apply continuous_clm_apply.mpr;intro w
 have eq(x:T):(directionJ t (L x)).toContinuousLinearMap w=oscDrop t (∑i,L x i w):=by
  change (directionJ t (L x)) w=_;rw[directionJ,LinearMap.comp_apply,LinearMap.sum_apply]
 exact ((oscDrop t).toContinuousLinearMap.continuous.comp (continuous_finset_sum (univ:Finset I) (fun i _=>c w i))).congr (fun x=>(eq x).symm)
#print axioms forFamily
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
