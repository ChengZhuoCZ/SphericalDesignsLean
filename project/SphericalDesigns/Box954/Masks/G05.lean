import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes10 : ∀i:Fin 16,accepted (160+i.val):=by decide +kernel
theorem nodes11 : ∀i:Fin 16,accepted (176+i.val):=by decide +kernel
theorem n20 : activeCount 321 16 = 4:=by decide +kernel
theorem n21 : activeCount 337 16 = 9:=by decide +kernel
theorem n22 : activeCount 353 16 = 5:=by decide +kernel
theorem n23 : activeCount 369 16 = 8:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
