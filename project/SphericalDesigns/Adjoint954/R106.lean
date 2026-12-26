import SphericalDesigns.Adjoint954.R106Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR106:∀c:Bool,WR106.check c:=by decide +kernel
theorem sumsR106:((List.range 250).map (fun j=> (WR106.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR106: adjResidualSum WR106 muR106 false 48 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR106
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
