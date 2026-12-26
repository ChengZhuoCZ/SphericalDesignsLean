import SphericalDesigns.Adjoint954.R043Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR043:∀c:Bool,WR043.check c:=by decide +kernel
theorem sumsR043:((List.range 250).map (fun j=> (WR043.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR043: adjResidualSum WR043 muR043 true 43 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR043
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
