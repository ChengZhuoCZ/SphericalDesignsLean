import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_15:chunk (maj false) 480 32=0:=by decide +kernel
theorem seg1_15:chunk (maj true) 480 32=0:=by decide +kernel
theorem seg2_15:chunk gabs 480 24=24817476178:=by decide +kernel
theorem gbounded15 : ∀i:Fin 24,gabs (480+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
