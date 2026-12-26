import SphericalDesigns.Adjoint954.R005Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR005:∀c:Bool,WR005.check c:=by decide +kernel
theorem sumsR005:((List.range 250).map (fun j=> (WR005.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR005: adjResidualSum WR005 muR005 true 5 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR005
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
