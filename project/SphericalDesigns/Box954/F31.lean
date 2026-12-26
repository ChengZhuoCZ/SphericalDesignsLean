import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem far31:∀r:Fin 8,farOK 0 (306+r.val)=true ∧ farOK 1 (306+r.val)=true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
