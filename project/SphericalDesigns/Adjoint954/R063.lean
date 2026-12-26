import SphericalDesigns.Adjoint954.R063Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR063:∀c:Bool,WR063.check c:=by decide +kernel
theorem sumsR063:((List.range 250).map (fun j=> (WR063.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR063: adjResidualSum WR063 muR063 false 5 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR063
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
