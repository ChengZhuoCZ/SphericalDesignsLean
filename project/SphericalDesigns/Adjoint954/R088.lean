import SphericalDesigns.Adjoint954.R088Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR088:∀c:Bool,WR088.check c:=by decide +kernel
theorem sumsR088:((List.range 250).map (fun j=> (WR088.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR088: adjResidualSum WR088 muR088 false 30 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR088
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
