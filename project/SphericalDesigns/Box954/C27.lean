import SphericalDesigns.Box954.SourceCaps
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem cap27:∀j:Fin 16,∀n:Fin 15,maxSrc (cells[432+j.val]!) n.val≤caps[n.val]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
