import SphericalDesigns.Mass954.RoundPhysicalInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem stop13(s:Bool)(i:Fin 16): Fast.stop s (208+i.val):=by cases s <;> revert i <;> decide +kernel
theorem coreB13(i:Fin 16): Fast.coreB (208+i.val):=by revert i <;> decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
