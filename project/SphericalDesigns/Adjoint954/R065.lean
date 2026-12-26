import SphericalDesigns.Adjoint954.R065Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR065:∀c:Bool,WR065.check c:=by decide +kernel
theorem sumsR065:((List.range 250).map (fun j=> (WR065.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR065: adjResidualSum WR065 muR065 false 7 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR065
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
