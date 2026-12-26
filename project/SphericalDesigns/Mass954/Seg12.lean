import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_12:chunk (maj false) 384 32=0:=by decide +kernel
theorem seg1_12:chunk (maj true) 384 32=0:=by decide +kernel
theorem seg2_12:chunk gabs 384 32=15888110314:=by decide +kernel
theorem gbounded12 : ∀i:Fin 32,gabs (384+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
