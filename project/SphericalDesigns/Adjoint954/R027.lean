import SphericalDesigns.Adjoint954.R027Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR027:∀c:Bool,WR027.check c:=by decide +kernel
theorem sumsR027:((List.range 250).map (fun j=> (WR027.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR027: adjResidualSum WR027 muR027 true 27 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR027
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
