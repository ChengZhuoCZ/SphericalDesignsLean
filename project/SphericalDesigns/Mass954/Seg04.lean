import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_04:chunk (maj false) 128 32=1468402:=by decide +kernel
theorem seg1_04:chunk (maj true) 128 32=94807:=by decide +kernel
theorem seg2_04:chunk gabs 128 32=15980183160:=by decide +kernel
theorem gbounded04 : ∀i:Fin 32,gabs (128+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
