import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_05:chunk (maj false) 160 32=94593:=by decide +kernel
theorem seg1_05:chunk (maj true) 160 32=5820:=by decide +kernel
theorem seg2_05:chunk gabs 160 32=15894798571:=by decide +kernel
theorem gbounded05 : ∀i:Fin 32,gabs (160+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
