import SphericalDesigns.Mass954.RoundPhysicalInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem stop09(s:Bool)(i:Fin 16): Fast.stop s (144+i.val):=by cases s <;> revert i <;> decide +kernel
theorem coreB09(i:Fin 16): Fast.coreB (144+i.val):=by revert i <;> decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
