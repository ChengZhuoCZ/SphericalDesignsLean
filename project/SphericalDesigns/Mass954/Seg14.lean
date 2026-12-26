import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_14:chunk (maj false) 448 32=0:=by decide +kernel
theorem seg1_14:chunk (maj true) 448 32=0:=by decide +kernel
theorem seg2_14:chunk gabs 448 32=15117152209:=by decide +kernel
theorem gbounded14 : ∀i:Fin 32,gabs (448+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
