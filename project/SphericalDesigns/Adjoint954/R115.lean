import SphericalDesigns.Adjoint954.R115Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR115:∀c:Bool,WR115.check c:=by decide +kernel
theorem sumsR115:((List.range 250).map (fun j=> (WR115.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR115: adjResidualSum WR115 muR115 false 57 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR115
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
