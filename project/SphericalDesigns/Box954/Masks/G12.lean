import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes24 : ∀i:Fin 16,accepted (384+i.val):=by decide +kernel
theorem nodes25 : ∀i:Fin 16,accepted (400+i.val):=by decide +kernel
theorem n48 : activeCount 769 16 = 8:=by decide +kernel
theorem n49 : activeCount 785 16 = 8:=by decide +kernel
theorem n50 : activeCount 801 16 = 5:=by decide +kernel
theorem n51 : activeCount 817 16 = 6:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
