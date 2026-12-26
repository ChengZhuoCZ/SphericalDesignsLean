import SphericalDesigns.Adjoint954.R068Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR068:∀c:Bool,WR068.check c:=by decide +kernel
theorem sumsR068:((List.range 250).map (fun j=> (WR068.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR068: adjResidualSum WR068 muR068 false 10 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR068
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
