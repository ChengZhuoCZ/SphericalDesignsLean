import SphericalDesigns.Adjoint954.R101Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR101:∀c:Bool,WR101.check c:=by decide +kernel
theorem sumsR101:((List.range 250).map (fun j=> (WR101.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR101: adjResidualSum WR101 muR101 false 43 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR101
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
