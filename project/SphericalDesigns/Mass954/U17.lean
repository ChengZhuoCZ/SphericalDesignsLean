import SphericalDesigns.Mass954.ApproxRound
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem check17(c:Bool)(i:Fin 32):trueRound c (544+i.val):=by cases c <;> revert i <;> decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
