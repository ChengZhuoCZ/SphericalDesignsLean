import SphericalDesigns.Adjoint954.R072Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR072:∀c:Bool,WR072.check c:=by decide +kernel
theorem sumsR072:((List.range 250).map (fun j=> (WR072.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR072: adjResidualSum WR072 muR072 false 14 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR072
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
