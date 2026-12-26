import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes0 : ∀i:Fin 16,accepted (0+i.val):=by decide +kernel
theorem nodes1 : ∀i:Fin 16,accepted (16+i.val):=by decide +kernel
theorem n0 : activeCount 1 16 = 2:=by decide +kernel
theorem n1 : activeCount 17 16 = 3:=by decide +kernel
theorem n2 : activeCount 33 16 = 5:=by decide +kernel
theorem n3 : activeCount 49 16 = 3:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
