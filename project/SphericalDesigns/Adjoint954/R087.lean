import SphericalDesigns.Adjoint954.R087Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR087:∀c:Bool,WR087.check c:=by decide +kernel
theorem sumsR087:((List.range 250).map (fun j=> (WR087.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR087: adjResidualSum WR087 muR087 false 29 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR087
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
