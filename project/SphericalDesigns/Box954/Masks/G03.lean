import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes6 : ∀i:Fin 16,accepted (96+i.val):=by decide +kernel
theorem nodes7 : ∀i:Fin 16,accepted (112+i.val):=by decide +kernel
theorem n12 : activeCount 193 16 = 4:=by decide +kernel
theorem n13 : activeCount 209 16 = 6:=by decide +kernel
theorem n14 : activeCount 225 16 = 7:=by decide +kernel
theorem n15 : activeCount 241 16 = 5:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
