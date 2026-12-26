import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_11:chunk (maj false) 352 32=0:=by decide +kernel
theorem seg1_11:chunk (maj true) 352 32=0:=by decide +kernel
theorem seg2_11:chunk gabs 352 32=15532622045:=by decide +kernel
theorem gbounded11 : ∀i:Fin 32,gabs (352+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
