import SphericalDesigns.Adjoint954.R052Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR052:∀c:Bool,WR052.check c:=by decide +kernel
theorem sumsR052:((List.range 250).map (fun j=> (WR052.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR052: adjResidualSum WR052 muR052 true 52 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR052
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
