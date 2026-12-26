import SphericalDesigns.Adjoint954.R089Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR089:∀c:Bool,WR089.check c:=by decide +kernel
theorem sumsR089:((List.range 250).map (fun j=> (WR089.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR089: adjResidualSum WR089 muR089 false 31 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR089
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
