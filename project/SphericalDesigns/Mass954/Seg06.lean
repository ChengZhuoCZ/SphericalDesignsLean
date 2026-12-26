import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_06:chunk (maj false) 192 32=10250:=by decide +kernel
theorem seg1_06:chunk (maj true) 192 32=581:=by decide +kernel
theorem seg2_06:chunk gabs 192 32=15550445669:=by decide +kernel
theorem gbounded06 : ∀i:Fin 32,gabs (192+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
