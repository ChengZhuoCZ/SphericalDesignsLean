import SphericalDesigns.Adjoint954.R007Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR007:∀c:Bool,WR007.check c:=by decide +kernel
theorem sumsR007:((List.range 250).map (fun j=> (WR007.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR007: adjResidualSum WR007 muR007 true 7 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR007
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
