import SphericalDesigns.Adjoint954.R103Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR103:∀c:Bool,WR103.check c:=by decide +kernel
theorem sumsR103:((List.range 250).map (fun j=> (WR103.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR103: adjResidualSum WR103 muR103 false 45 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR103
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
