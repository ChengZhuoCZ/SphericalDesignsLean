import SphericalDesigns.Adjoint954.R031Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR031:∀c:Bool,WR031.check c:=by decide +kernel
theorem sumsR031:((List.range 250).map (fun j=> (WR031.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR031: adjResidualSum WR031 muR031 true 31 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR031
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
