import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_01:chunk (maj false) 32 32=32089641246462:=by decide +kernel
theorem seg1_01:chunk (maj true) 32 32=1148507980588:=by decide +kernel
theorem seg2_01:chunk gabs 32 32=16967079174:=by decide +kernel
theorem gbounded01 : ∀i:Fin 32,gabs (32+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
