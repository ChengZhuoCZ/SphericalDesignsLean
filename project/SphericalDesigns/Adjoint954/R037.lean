import SphericalDesigns.Adjoint954.R037Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR037:∀c:Bool,WR037.check c:=by decide +kernel
theorem sumsR037:((List.range 250).map (fun j=> (WR037.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR037: adjResidualSum WR037 muR037 true 37 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR037
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
