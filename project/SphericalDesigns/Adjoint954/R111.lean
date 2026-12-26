import SphericalDesigns.Adjoint954.R111Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR111:∀c:Bool,WR111.check c:=by decide +kernel
theorem sumsR111:((List.range 250).map (fun j=> (WR111.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR111: adjResidualSum WR111 muR111 false 53 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR111
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
