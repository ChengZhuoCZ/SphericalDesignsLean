import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes28 : ∀i:Fin 16,accepted (448+i.val):=by decide +kernel
theorem nodes29 : ∀i:Fin 16,accepted (464+i.val):=by decide +kernel
theorem n56 : activeCount 897 16 = 8:=by decide +kernel
theorem n57 : activeCount 913 16 = 6:=by decide +kernel
theorem n58 : activeCount 929 16 = 7:=by decide +kernel
theorem n59 : activeCount 945 9 = 6:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
