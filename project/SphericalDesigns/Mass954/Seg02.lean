import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_02:chunk (maj false) 64 32=6359390675:=by decide +kernel
theorem seg1_02:chunk (maj true) 64 32=436391126:=by decide +kernel
theorem seg2_02:chunk gabs 64 32=15338951541:=by decide +kernel
theorem gbounded02 : ∀i:Fin 32,gabs (64+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
