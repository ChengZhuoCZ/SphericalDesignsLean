import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes20 : ∀i:Fin 16,accepted (320+i.val):=by decide +kernel
theorem nodes21 : ∀i:Fin 16,accepted (336+i.val):=by decide +kernel
theorem n40 : activeCount 641 16 = 7:=by decide +kernel
theorem n41 : activeCount 657 16 = 5:=by decide +kernel
theorem n42 : activeCount 673 16 = 6:=by decide +kernel
theorem n43 : activeCount 689 16 = 9:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
