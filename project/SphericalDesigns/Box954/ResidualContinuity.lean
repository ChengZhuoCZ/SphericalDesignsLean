import SphericalDesigns.Box954.MotionContinuity
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped InnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 850000
private theorem observeContinuous{T I:Type*}[TopologicalSpace T][Fintype I](t:ℕ)
 (A:T→I→FullRows t)(hc:∀i,Continuous (fun x=>A x i)):
 Continuous (fun x=>observeRows t (A x)):=
 (oscDrop t).toContinuousLinearMap.continuous.comp (continuous_finset_sum (univ:Finset I) (fun i _=>hc i))
lemma value_cont {T:Type*}[TopologicalSpace T]{q:T→chartCell}{w:T→EE}
 (hq:Continuous q)(hw:Continuous w):Continuous (fun z=>oscValue (q z) (w z)):=by
 let A(z:T)(i:CloudVertex):=scaledRows 953 (actualPoint (q z) (directionsOf (w z)) i)
 have per(i:CloudVertex):Continuous (fun z=>A z i):=by
  have v:=vel_continuous hq hw i
  have cp:Continuous (fun z=>actualPoint (q z) (directionsOf (w z)) i):=
    (((Real.continuous_cos.comp v.norm).smul ((seed_continuous i).comp hq)).add ((Real.continuous_sinc.comp v.norm).smul v)).subtype_mk _
  exact (continuous_scaledRows 953).comp cp
 exact observeContinuous 953 A per
#print axioms value_cont
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
