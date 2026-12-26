import SphericalDesigns.Mass954.RoundPhysicalInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem stop15(s:Bool)(i:Fin 10): Fast.stop s (240+i.val):=by cases s <;> revert i <;> decide +kernel
theorem coreB15(i:Fin 15): Fast.coreB (240+i.val):=by revert i <;> decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
