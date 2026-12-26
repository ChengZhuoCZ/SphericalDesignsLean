import SphericalDesigns.Box954.Zones
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem actualCap16:∀h:Fin 16,∀n:Fin 15,physicalCap (256+h.val) n.val=true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
