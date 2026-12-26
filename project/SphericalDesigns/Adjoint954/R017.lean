import SphericalDesigns.Adjoint954.R017Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR017:∀c:Bool,WR017.check c:=by decide +kernel
theorem sumsR017:((List.range 250).map (fun j=> (WR017.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR017: adjResidualSum WR017 muR017 true 17 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR017
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
