import SphericalDesigns.Box954.MotionData
import SphericalDesigns.JointGrid954.I02
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- Reuse both actual signed polynomial endpoints, not merely unsigned majorants.
The third packed component is intentionally recomputed: we use the single
geodesic constant 13/100 on all latitudes. -/
theorem transport2 : ∀i:Fin 16,
 (cells[32+i.val]!).1=(Grid.ws2[i.val]!).1 ∧
 (cells[32+i.val]!).2.1=(Grid.ws2[i.val]!).2.1 ∧
 ∀k:Fin 15,checkM (32+i.val) k.val=true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
