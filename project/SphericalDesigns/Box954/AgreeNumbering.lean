import SphericalDesigns.Box954.MotionContinuity
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped InnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 850000
def chartV:directionFamily EE:=fun z=>directionsOf z.val.2
set_option maxRecDepth 8192
private theorem observation_reindex {A B:Type*}[Fintype A][Fintype B](t:ℕ)
 (e:A≃B)(X:B→FullRows t):
 restrictOsc t (∑i:A,X (e i))=observeRows t X:=by
 apply congrArg (restrictOsc t) (Equiv.sum_comp e X)
theorem numbered_agrees(z:productDomain EE):trueMovement chartV z=oscValue (pairChart z) z.val.2:=by
 unfold trueMovement physicalNodes chartV oscValue
 exact observation_reindex 953 numberedVertex (fun i:CloudVertex=>scaledRows 953 (actualPoint (pairChart z) (directionsOf z.val.2) i))
#print axioms numbered_agrees
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
