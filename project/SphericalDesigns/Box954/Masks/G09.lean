import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes18 : ∀i:Fin 16,accepted (288+i.val):=by decide +kernel
theorem nodes19 : ∀i:Fin 16,accepted (304+i.val):=by decide +kernel
theorem n36 : activeCount 577 16 = 5:=by decide +kernel
theorem n37 : activeCount 593 16 = 6:=by decide +kernel
theorem n38 : activeCount 609 16 = 8:=by decide +kernel
theorem n39 : activeCount 625 16 = 6:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
