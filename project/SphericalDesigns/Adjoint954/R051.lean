import SphericalDesigns.Adjoint954.R051Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR051:∀c:Bool,WR051.check c:=by decide +kernel
theorem sumsR051:((List.range 250).map (fun j=> (WR051.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR051: adjResidualSum WR051 muR051 true 51 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR051
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
