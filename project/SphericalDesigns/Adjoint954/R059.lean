import SphericalDesigns.Adjoint954.R059Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR059:∀c:Bool,WR059.check c:=by decide +kernel
theorem sumsR059:((List.range 250).map (fun j=> (WR059.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR059: adjResidualSum WR059 muR059 false 1 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR059
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
