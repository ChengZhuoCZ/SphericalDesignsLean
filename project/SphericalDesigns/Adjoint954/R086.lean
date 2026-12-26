import SphericalDesigns.Adjoint954.R086Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR086:∀c:Bool,WR086.check c:=by decide +kernel
theorem sumsR086:((List.range 250).map (fun j=> (WR086.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR086: adjResidualSum WR086 muR086 false 28 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR086
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
