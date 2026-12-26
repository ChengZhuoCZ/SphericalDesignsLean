import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes16 : ∀i:Fin 16,accepted (256+i.val):=by decide +kernel
theorem nodes17 : ∀i:Fin 16,accepted (272+i.val):=by decide +kernel
theorem n32 : activeCount 513 16 = 7:=by decide +kernel
theorem n33 : activeCount 529 16 = 5:=by decide +kernel
theorem n34 : activeCount 545 16 = 9:=by decide +kernel
theorem n35 : activeCount 561 16 = 6:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
