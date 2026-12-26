import SphericalDesigns.LatitudeSeed300
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem seedAtStart: |(seed300 (-125) (1009/954)).1.lo|<(Q300:ℤ)/10 := by decide +kernel
#print axioms seedAtStart
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
