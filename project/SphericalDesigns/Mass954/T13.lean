import SphericalDesigns.Mass954.TieData
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem compP13:∀i:Fin 32,compP (416+i.val):=by decide +kernel
theorem popP13:∀i:Fin 32,popP (416+i.val):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
