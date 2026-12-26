import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes12 : ∀i:Fin 16,accepted (192+i.val):=by decide +kernel
theorem nodes13 : ∀i:Fin 16,accepted (208+i.val):=by decide +kernel
theorem n24 : activeCount 385 16 = 5:=by decide +kernel
theorem n25 : activeCount 401 16 = 6:=by decide +kernel
theorem n26 : activeCount 417 16 = 7:=by decide +kernel
theorem n27 : activeCount 433 16 = 6:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
