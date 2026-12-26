import SphericalDesigns.Direct954.Words
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000
theorem t0 : samplePack 0=tword 0:=by decide +kernel
theorem norm0 : 100*SphereCert.Radix.rowL1 halfWord 250 (packedR 0 tword)≤2^74:=by decide +kernel
theorem q0 : 100*qrow 0≤271*2^26:=by decide +kernel
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
