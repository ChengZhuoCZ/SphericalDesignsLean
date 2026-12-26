import SphericalDesigns.Adjoint954.R045Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR045:∀c:Bool,WR045.check c:=by decide +kernel
theorem sumsR045:((List.range 250).map (fun j=> (WR045.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR045: adjResidualSum WR045 muR045 true 45 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR045
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
