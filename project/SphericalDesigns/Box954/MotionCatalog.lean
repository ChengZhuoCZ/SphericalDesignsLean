import SphericalDesigns.Box954.MotionData
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
def wtclass(j:Nat):Nat:=min 4 (seat j)
-- Source verification consists only of comparing the raw integers; no trust
-- in the claimed five possible catalog values is needed.
theorem motionDataMatch(j:Fin 504):cells[j.val]!.2.2=cells[wtclass j.val]!.2.2:=by revert j;decide +kernel
theorem radiusMatch(j:Fin 504):offRadius (seat j.val)=offRadius (seat (wtclass j.val)):=by revert j;decide +kernel
theorem fiveCases:∀d:Fin 5,∀k:Fin 15, checkM d.val k.val=true:=by decide +kernel
theorem all_real_motion_caps(j:Fin 504)(k:Fin 15):checkM j.val k.val=true:=by
 let d:Fin 5:=⟨wtclass j.val,by unfold wtclass;omega⟩
 have cmp:=of_decide_eq_true (fiveCases d k)
 apply decide_eq_true
 unfold motionW; rw[radiusMatch j,motionDataMatch j];exact cmp
#print axioms all_real_motion_caps
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
