import SphericalDesigns.Box954.MotionData
import SphericalDesigns.JointGrid954.I31
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- Reuse both actual signed polynomial endpoints, not merely unsigned majorants.
The third packed component is intentionally recomputed: we use the single
geodesic constant 13/100 on all latitudes. -/
theorem transport31 : ∀i:Fin 8,
 (cells[496+i.val]!).1=(Grid.ws31[i.val]!).1 ∧
 (cells[496+i.val]!).2.1=(Grid.ws31[i.val]!).2.1 ∧
 ∀k:Fin 15,checkM (496+i.val) k.val=true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
