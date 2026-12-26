import SphericalDesigns.Adjoint954.R008Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR008:∀c:Bool,WR008.check c:=by decide +kernel
theorem sumsR008:((List.range 250).map (fun j=> (WR008.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR008: adjResidualSum WR008 muR008 true 8 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR008
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
