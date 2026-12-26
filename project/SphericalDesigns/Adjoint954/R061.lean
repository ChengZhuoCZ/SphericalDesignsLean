import SphericalDesigns.Adjoint954.R061Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR061:∀c:Bool,WR061.check c:=by decide +kernel
theorem sumsR061:((List.range 250).map (fun j=> (WR061.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR061: adjResidualSum WR061 muR061 false 3 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR061
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
