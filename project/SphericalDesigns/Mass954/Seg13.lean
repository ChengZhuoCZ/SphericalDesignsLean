import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_13:chunk (maj false) 416 32=0:=by decide +kernel
theorem seg1_13:chunk (maj true) 416 32=0:=by decide +kernel
theorem seg2_13:chunk gabs 416 32=17144527884:=by decide +kernel
theorem gbounded13 : ∀i:Fin 32,gabs (416+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
