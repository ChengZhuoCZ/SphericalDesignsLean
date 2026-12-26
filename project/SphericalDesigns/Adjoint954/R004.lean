import SphericalDesigns.Adjoint954.R004Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR004:∀c:Bool,WR004.check c:=by decide +kernel
theorem sumsR004:((List.range 250).map (fun j=> (WR004.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR004: adjResidualSum WR004 muR004 true 4 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR004
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
