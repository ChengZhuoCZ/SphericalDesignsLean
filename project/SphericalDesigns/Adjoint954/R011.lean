import SphericalDesigns.Adjoint954.R011Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR011:∀c:Bool,WR011.check c:=by decide +kernel
theorem sumsR011:((List.range 250).map (fun j=> (WR011.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR011: adjResidualSum WR011 muR011 true 11 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR011
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
