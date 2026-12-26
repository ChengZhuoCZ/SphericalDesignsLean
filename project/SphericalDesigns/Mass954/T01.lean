import SphericalDesigns.Mass954.TieData
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem compP01:∀i:Fin 32,compP (32+i.val):=by decide +kernel
theorem popP01:∀i:Fin 32,popP (32+i.val):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
