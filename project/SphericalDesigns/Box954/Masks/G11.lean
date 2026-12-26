import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes22 : ∀i:Fin 16,accepted (352+i.val):=by decide +kernel
theorem nodes23 : ∀i:Fin 16,accepted (368+i.val):=by decide +kernel
theorem n44 : activeCount 705 16 = 7:=by decide +kernel
theorem n45 : activeCount 721 16 = 7:=by decide +kernel
theorem n46 : activeCount 737 16 = 5:=by decide +kernel
theorem n47 : activeCount 753 16 = 9:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
