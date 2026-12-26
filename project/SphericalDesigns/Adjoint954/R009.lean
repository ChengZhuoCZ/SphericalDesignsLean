import SphericalDesigns.Adjoint954.R009Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR009:∀c:Bool,WR009.check c:=by decide +kernel
theorem sumsR009:((List.range 250).map (fun j=> (WR009.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR009: adjResidualSum WR009 muR009 true 9 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR009
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
