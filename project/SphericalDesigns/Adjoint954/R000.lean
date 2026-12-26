import SphericalDesigns.Adjoint954.R000Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR000:∀c:Bool,WR000.check c:=by decide +kernel
theorem sumsR000:((List.range 250).map (fun j=> (WR000.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR000: adjResidualSum WR000 muR000 true 0 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR000
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
