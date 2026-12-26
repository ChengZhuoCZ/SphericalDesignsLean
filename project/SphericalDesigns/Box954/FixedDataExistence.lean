import SphericalDesigns.Box954.FixedPhysicalData
import SphericalDesigns.BoxCenter954.VerifiedAnchor
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
/-- One actual, fixed mass vector, defect vector and null vector, not per-row choices. -/
theorem fixedPhysicalData:Nonempty FixedData:=by
 obtain ⟨m,p,hm,hp,hb⟩:=CenterWords.verified_baseline
 obtain ⟨a,ha,hd,hq,hw⟩:=CenterWords.verified_physical_anchor
 exact ⟨⟨m,p,a,hm,hp,ha,hd,hq,fun c j=>(hb c j).le,hw⟩⟩
#print axioms fixedPhysicalData
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
