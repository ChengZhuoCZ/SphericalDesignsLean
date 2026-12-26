import SphericalDesigns.Adjoint954.R026Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR026:∀c:Bool,WR026.check c:=by decide +kernel
theorem sumsR026:((List.range 250).map (fun j=> (WR026.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR026: adjResidualSum WR026 muR026 true 26 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR026
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
