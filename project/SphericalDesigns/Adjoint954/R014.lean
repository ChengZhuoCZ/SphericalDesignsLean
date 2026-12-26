import SphericalDesigns.Adjoint954.R014Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR014:∀c:Bool,WR014.check c:=by decide +kernel
theorem sumsR014:((List.range 250).map (fun j=> (WR014.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR014: adjResidualSum WR014 muR014 true 14 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR014
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
