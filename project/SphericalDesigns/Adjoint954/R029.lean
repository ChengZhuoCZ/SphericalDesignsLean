import SphericalDesigns.Adjoint954.R029Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR029:∀c:Bool,WR029.check c:=by decide +kernel
theorem sumsR029:((List.range 250).map (fun j=> (WR029.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR029: adjResidualSum WR029 muR029 true 29 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR029
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
