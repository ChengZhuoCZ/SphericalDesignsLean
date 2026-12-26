import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_03:chunk (maj false) 96 32=49293722:=by decide +kernel
theorem seg1_03:chunk (maj true) 96 32=3375999:=by decide +kernel
theorem seg2_03:chunk gabs 96 32=16088752418:=by decide +kernel
theorem gbounded03 : ∀i:Fin 32,gabs (96+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
