import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem nodes26 : ∀i:Fin 16,accepted (416+i.val):=by decide +kernel
theorem nodes27 : ∀i:Fin 16,accepted (432+i.val):=by decide +kernel
theorem n52 : activeCount 833 16 = 8:=by decide +kernel
theorem n53 : activeCount 849 16 = 8:=by decide +kernel
theorem n54 : activeCount 865 16 = 6:=by decide +kernel
theorem n55 : activeCount 881 16 = 7:=by decide +kernel

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
