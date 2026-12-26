import SphericalDesigns.Mass954.SeedInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem okPop10:∀i:Fin 32,okPop (320+i.val):=by decide +kernel
theorem okPref10:∀i:Fin 32,okPref (320+i.val):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
