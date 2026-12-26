import SphericalDesigns.Adjoint954.R001Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR001:∀c:Bool,WR001.check c:=by decide +kernel
theorem sumsR001:((List.range 250).map (fun j=> (WR001.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR001: adjResidualSum WR001 muR001 true 1 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR001
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
