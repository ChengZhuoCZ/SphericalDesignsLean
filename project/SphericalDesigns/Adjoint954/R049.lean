import SphericalDesigns.Adjoint954.R049Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR049:∀c:Bool,WR049.check c:=by decide +kernel
theorem sumsR049:((List.range 250).map (fun j=> (WR049.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR049: adjResidualSum WR049 muR049 true 49 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR049
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
