import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes2 : ∀i:Fin 16,accepted (32+i.val):=by decide +kernel
theorem nodes3 : ∀i:Fin 16,accepted (48+i.val):=by decide +kernel
theorem n4 : activeCount 65 16 = 6:=by decide +kernel
theorem n5 : activeCount 81 16 = 6:=by decide +kernel
theorem n6 : activeCount 97 16 = 5:=by decide +kernel
theorem n7 : activeCount 113 16 = 4:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
