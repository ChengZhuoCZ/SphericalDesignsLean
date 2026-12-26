import SphericalDesigns.Adjoint954.R013Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR013:∀c:Bool,WR013.check c:=by decide +kernel
theorem sumsR013:((List.range 250).map (fun j=> (WR013.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR013: adjResidualSum WR013 muR013 true 13 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR013
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
