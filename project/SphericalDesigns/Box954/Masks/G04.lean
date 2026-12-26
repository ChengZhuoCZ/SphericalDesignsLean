import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes8 : ∀i:Fin 16,accepted (128+i.val):=by decide +kernel
theorem nodes9 : ∀i:Fin 16,accepted (144+i.val):=by decide +kernel
theorem n16 : activeCount 257 16 = 6:=by decide +kernel
theorem n17 : activeCount 273 16 = 6:=by decide +kernel
theorem n18 : activeCount 289 16 = 5:=by decide +kernel
theorem n19 : activeCount 305 16 = 6:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
