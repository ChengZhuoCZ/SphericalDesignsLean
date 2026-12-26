import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_00:chunk (maj false) 0 32=13175702943680767:=by decide +kernel
theorem seg1_00:chunk (maj true) 0 32=5816629351508161:=by decide +kernel
theorem seg2_00:chunk gabs 0 32=28073065730:=by decide +kernel
theorem gbounded00 : ∀i:Fin 32,gabs (0+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
