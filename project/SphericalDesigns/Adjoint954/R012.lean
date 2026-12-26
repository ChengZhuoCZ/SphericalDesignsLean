import SphericalDesigns.Adjoint954.R012Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR012:∀c:Bool,WR012.check c:=by decide +kernel
theorem sumsR012:((List.range 250).map (fun j=> (WR012.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR012: adjResidualSum WR012 muR012 true 12 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR012
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
