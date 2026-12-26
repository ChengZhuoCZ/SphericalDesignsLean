import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes14 : ∀i:Fin 16,accepted (224+i.val):=by decide +kernel
theorem nodes15 : ∀i:Fin 16,accepted (240+i.val):=by decide +kernel
theorem n28 : activeCount 449 16 = 7:=by decide +kernel
theorem n29 : activeCount 465 16 = 8:=by decide +kernel
theorem n30 : activeCount 481 16 = 6:=by decide +kernel
theorem n31 : activeCount 497 16 = 5:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
