import SphericalDesigns.Adjoint954.R113Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR113:∀c:Bool,WR113.check c:=by decide +kernel
theorem sumsR113:((List.range 250).map (fun j=> (WR113.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR113: adjResidualSum WR113 muR113 false 55 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR113
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
