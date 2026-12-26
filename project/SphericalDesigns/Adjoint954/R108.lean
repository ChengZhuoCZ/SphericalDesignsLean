import SphericalDesigns.Adjoint954.R108Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR108:∀c:Bool,WR108.check c:=by decide +kernel
theorem sumsR108:((List.range 250).map (fun j=> (WR108.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR108: adjResidualSum WR108 muR108 false 50 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR108
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
