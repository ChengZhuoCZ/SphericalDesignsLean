import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_08:chunk (maj false) 256 32=318:=by decide +kernel
theorem seg1_08:chunk (maj true) 256 32=13:=by decide +kernel
theorem seg2_08:chunk gabs 256 32=17851949526:=by decide +kernel
theorem gbounded08 : ∀i:Fin 32,gabs (256+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
