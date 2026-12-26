import SphericalDesigns.Adjoint954.R114Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR114:∀c:Bool,WR114.check c:=by decide +kernel
theorem sumsR114:((List.range 250).map (fun j=> (WR114.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR114: adjResidualSum WR114 muR114 false 56 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR114
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
