import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes30 : ∀i:Fin 16,accepted (480+i.val):=by decide +kernel
theorem nodes31 : ∀i:Fin 8,accepted (496+i.val):=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
