import SphericalDesigns.Mass954.SeedInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem okPop14:∀i:Fin 32,okPop (448+i.val):=by decide +kernel
theorem okPref14:∀i:Fin 32,okPref (448+i.val):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
