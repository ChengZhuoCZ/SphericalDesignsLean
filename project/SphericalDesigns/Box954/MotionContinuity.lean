import SphericalDesigns.Box954.CanonicalDifferential
import SphericalDesigns.Box954.CanonicalRight
import SphericalDesigns.Box954.CoupledPhysical
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped InnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 850000
abbrev EE:=allowedMotion
abbrev FF:=OscRows 953
def chartJ(q:chartCell):EE→L[ℝ]FF:=(actualJ q).toContinuousLinearMap
lemma angle_continuous(i:CloudVertex):Continuous (fun q:chartCell=>phi i.1 (chartSign i.1 (globalOffset q i.1 i.2))):=by
 rcases i with ⟨j,k⟩
 have coord(c:Bool):Continuous (fun q:chartCell=>q.val c j):=
  (continuous_apply j).comp ((continuous_apply c).comp continuous_subtype_val)
 have z:Continuous (fun q:chartCell=>siteZ j (q.val true j)):=(coord true).div_const _
 have s:=continuous_spread j (coord true) (coord false)
 have off:Continuous (fun q:chartCell=>globalOffset q j k):=by cases k <;>first|exact z.add s|exact z.sub s
 simpa only[chartSign_eq] using (continuous_const.add (continuous_const.mul off)).div_const (954:ℝ)
lemma seed_continuous(i:CloudVertex):Continuous (fun q:chartCell=>(originalSeed q i).val):=by
 exact continuous_axes3 ((Real.continuous_sin.comp (angle_continuous i)).mul continuous_const) ((Real.continuous_sin.comp (angle_continuous i)).mul continuous_const) (Real.continuous_cos.comp (angle_continuous i))
lemma vel_continuous {T:Type*}[TopologicalSpace T]{q:T→chartCell}{w:T→EE}
 (hq:Continuous q)(hw:Continuous w)(i:CloudVertex):Continuous (fun z=>linearVertex (q z) i (w z)):=by
 change Continuous (fun z=>tangentAt _ _ (chartSign i.1 (vNorth (directionsOf (w z) i.1) i.2)) (vEast (directionsOf (w z) i.1) i.2))
 simp only[(order_of_axes ..).1,(order_of_axes ..).2,chartSign_eq]
 apply continuous_tangent
 · simpa only[chartSign_eq] using (angle_continuous i).comp hq
 · exact continuous_const
 · exact continuous_const.mul ((continuous_motion_coord i true).comp hw)
 · exact (continuous_motion_coord i false).comp hw
#print axioms vel_continuous
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
