import SphericalDesigns.Adjoint954.R021Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR021:∀c:Bool,WR021.check c:=by decide +kernel
theorem sumsR021:((List.range 250).map (fun j=> (WR021.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR021: adjResidualSum WR021 muR021 true 21 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR021
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
