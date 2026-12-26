import SphericalDesigns.Adjoint954.R038Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR038:∀c:Bool,WR038.check c:=by decide +kernel
theorem sumsR038:((List.range 250).map (fun j=> (WR038.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR038: adjResidualSum WR038 muR038 true 38 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR038
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
