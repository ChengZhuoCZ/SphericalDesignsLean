import SphericalDesigns.Adjoint954.R040Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR040:∀c:Bool,WR040.check c:=by decide +kernel
theorem sumsR040:((List.range 250).map (fun j=> (WR040.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR040: adjResidualSum WR040 muR040 true 40 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR040
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
