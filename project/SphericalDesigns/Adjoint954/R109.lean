import SphericalDesigns.Adjoint954.R109Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR109:∀c:Bool,WR109.check c:=by decide +kernel
theorem sumsR109:((List.range 250).map (fun j=> (WR109.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR109: adjResidualSum WR109 muR109 false 51 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR109
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
