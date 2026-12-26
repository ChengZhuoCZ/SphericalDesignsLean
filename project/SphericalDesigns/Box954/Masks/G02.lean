import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes4 : ∀i:Fin 16,accepted (64+i.val):=by decide +kernel
theorem nodes5 : ∀i:Fin 16,accepted (80+i.val):=by decide +kernel
theorem n8 : activeCount 129 16 = 6:=by decide +kernel
theorem n9 : activeCount 145 16 = 5:=by decide +kernel
theorem n10 : activeCount 161 16 = 6:=by decide +kernel
theorem n11 : activeCount 177 16 = 5:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
