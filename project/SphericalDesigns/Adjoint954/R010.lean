import SphericalDesigns.Adjoint954.R010Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR010:∀c:Bool,WR010.check c:=by decide +kernel
theorem sumsR010:((List.range 250).map (fun j=> (WR010.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR010: adjResidualSum WR010 muR010 true 10 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR010
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
