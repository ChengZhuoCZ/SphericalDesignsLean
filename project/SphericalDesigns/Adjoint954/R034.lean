import SphericalDesigns.Adjoint954.R034Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR034:∀c:Bool,WR034.check c:=by decide +kernel
theorem sumsR034:((List.range 250).map (fun j=> (WR034.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR034: adjResidualSum WR034 muR034 true 34 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR034
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
