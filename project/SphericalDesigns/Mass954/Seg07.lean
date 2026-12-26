import SphericalDesigns.Mass954.Segments
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 131072
theorem seg0_07:chunk (maj false) 224 32=1656:=by decide +kernel
theorem seg1_07:chunk (maj true) 224 32=83:=by decide +kernel
theorem seg2_07:chunk gabs 224 32=17034772122:=by decide +kernel
theorem gbounded07 : ∀i:Fin 32,gabs (224+i.val)≤2^32:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
