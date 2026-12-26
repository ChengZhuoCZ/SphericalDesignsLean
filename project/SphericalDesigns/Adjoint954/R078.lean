import SphericalDesigns.Adjoint954.R078Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR078:∀c:Bool,WR078.check c:=by decide +kernel
theorem sumsR078:((List.range 250).map (fun j=> (WR078.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR078: adjResidualSum WR078 muR078 false 20 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR078
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
