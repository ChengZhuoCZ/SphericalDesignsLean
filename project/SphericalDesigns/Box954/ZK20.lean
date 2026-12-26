import SphericalDesigns.Box954.Zones
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem verifiedZ20:∀h:Fin 5,zoneWord 1 2 (10+h.val)=zoneAmt 1 2 (10+h.val):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
