import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_09:chunk (maj false) 288 32=70:=by decide +kernel
theorem seg1_09:chunk (maj true) 288 32=0:=by decide +kernel
theorem seg2_09:chunk gabs 288 32=14451936251:=by decide +kernel
theorem gbounded09 : ∀i:Fin 32,gabs (288+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
