import SphericalDesigns.Box954.SourceCaps
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem cap15:∀j:Fin 16,∀n:Fin 15,maxSrc (cells[240+j.val]!) n.val≤caps[n.val]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
