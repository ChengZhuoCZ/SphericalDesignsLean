import SphericalDesigns.Box954.MotionData
import SphericalDesigns.JointGrid954.I26
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- Reuse both actual signed polynomial endpoints, not merely unsigned majorants.
The third packed component is intentionally recomputed: we use the single
geodesic constant 13/100 on all latitudes. -/
theorem transport26 : ∀i:Fin 16,
 (cells[416+i.val]!).1=(Grid.ws26[i.val]!).1 ∧
 (cells[416+i.val]!).2.1=(Grid.ws26[i.val]!).2.1 ∧
 ∀k:Fin 15,checkM (416+i.val) k.val=true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
