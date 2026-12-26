import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_10:chunk (maj false) 320 32=17:=by decide +kernel
theorem seg1_10:chunk (maj true) 320 32=0:=by decide +kernel
theorem seg2_10:chunk gabs 320 32=15098857902:=by decide +kernel
theorem gbounded10 : ∀i:Fin 32,gabs (320+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
