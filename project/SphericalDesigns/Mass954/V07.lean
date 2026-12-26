import SphericalDesigns.Mass954.RoundPhysicalInput
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem stop07(s:Bool)(i:Fin 16): Fast.stop s (112+i.val):=by cases s <;> revert i <;> decide +kernel
theorem coreB07(i:Fin 16): Fast.coreB (112+i.val):=by revert i <;> decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
