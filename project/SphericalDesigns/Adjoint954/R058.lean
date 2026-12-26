import SphericalDesigns.Adjoint954.R058Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR058:∀c:Bool,WR058.check c:=by decide +kernel
theorem sumsR058:((List.range 250).map (fun j=> (WR058.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR058: adjResidualSum WR058 muR058 false 0 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR058
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
