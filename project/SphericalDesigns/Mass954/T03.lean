import SphericalDesigns.Mass954.TieData
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem compP03:∀i:Fin 32,compP (96+i.val):=by decide +kernel
theorem popP03:∀i:Fin 32,popP (96+i.val):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
