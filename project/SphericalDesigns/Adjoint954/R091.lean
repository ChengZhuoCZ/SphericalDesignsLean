import SphericalDesigns.Adjoint954.R091Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR091:∀c:Bool,WR091.check c:=by decide +kernel
theorem sumsR091:((List.range 250).map (fun j=> (WR091.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR091: adjResidualSum WR091 muR091 false 33 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR091
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
