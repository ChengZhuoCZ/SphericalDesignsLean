import SphericalDesigns.Adjoint954.R057Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR057:∀c:Bool,WR057.check c:=by decide +kernel
theorem sumsR057:((List.range 250).map (fun j=> (WR057.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR057: adjResidualSum WR057 muR057 true 57 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR057
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
