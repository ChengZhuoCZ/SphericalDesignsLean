import SphericalDesigns.Adjoint954.R069Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR069:∀c:Bool,WR069.check c:=by decide +kernel
theorem sumsR069:((List.range 250).map (fun j=> (WR069.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR069: adjResidualSum WR069 muR069 false 11 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR069
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
