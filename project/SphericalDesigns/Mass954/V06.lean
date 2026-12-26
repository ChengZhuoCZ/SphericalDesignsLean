import SphericalDesigns.Mass954.RoundPhysicalInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem stop06(s:Bool)(i:Fin 16): Fast.stop s (96+i.val):=by cases s <;> revert i <;> decide +kernel
theorem coreB06(i:Fin 16): Fast.coreB (96+i.val):=by revert i <;> decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
