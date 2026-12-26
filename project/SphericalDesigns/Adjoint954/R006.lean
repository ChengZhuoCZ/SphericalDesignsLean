import SphericalDesigns.Adjoint954.R006Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR006:∀c:Bool,WR006.check c:=by decide +kernel
theorem sumsR006:((List.range 250).map (fun j=> (WR006.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR006: adjResidualSum WR006 muR006 true 6 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR006
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
