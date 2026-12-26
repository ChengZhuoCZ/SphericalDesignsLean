import SphericalDesigns.Adjoint954.R084Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR084:∀c:Bool,WR084.check c:=by decide +kernel
theorem sumsR084:((List.range 250).map (fun j=> (WR084.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR084: adjResidualSum WR084 muR084 false 26 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR084
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
