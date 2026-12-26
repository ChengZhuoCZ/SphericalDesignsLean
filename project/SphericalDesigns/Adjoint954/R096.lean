import SphericalDesigns.Adjoint954.R096Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR096:∀c:Bool,WR096.check c:=by decide +kernel
theorem sumsR096:((List.range 250).map (fun j=> (WR096.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR096: adjResidualSum WR096 muR096 false 38 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR096
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
