import SphericalDesigns.Adjoint954.R053Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR053:∀c:Bool,WR053.check c:=by decide +kernel
theorem sumsR053:((List.range 250).map (fun j=> (WR053.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR053: adjResidualSum WR053 muR053 true 53 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR053
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
