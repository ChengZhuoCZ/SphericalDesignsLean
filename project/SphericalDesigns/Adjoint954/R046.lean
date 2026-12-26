import SphericalDesigns.Adjoint954.R046Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR046:∀c:Bool,WR046.check c:=by decide +kernel
theorem sumsR046:((List.range 250).map (fun j=> (WR046.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR046: adjResidualSum WR046 muR046 true 46 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR046
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
