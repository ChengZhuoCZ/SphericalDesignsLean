import SphericalDesigns.Adjoint954.R110Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR110:∀c:Bool,WR110.check c:=by decide +kernel
theorem sumsR110:((List.range 250).map (fun j=> (WR110.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR110: adjResidualSum WR110 muR110 false 52 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR110
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
