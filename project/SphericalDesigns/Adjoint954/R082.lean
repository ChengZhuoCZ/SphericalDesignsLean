import SphericalDesigns.Adjoint954.R082Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR082:∀c:Bool,WR082.check c:=by decide +kernel
theorem sumsR082:((List.range 250).map (fun j=> (WR082.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR082: adjResidualSum WR082 muR082 false 24 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR082
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
