import SphericalDesigns.Adjoint954.R073Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR073:∀c:Bool,WR073.check c:=by decide +kernel
theorem sumsR073:((List.range 250).map (fun j=> (WR073.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR073: adjResidualSum WR073 muR073 false 15 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR073
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
