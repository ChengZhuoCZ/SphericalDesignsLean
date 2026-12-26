import SphericalDesigns.Adjoint954.R112Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR112:∀c:Bool,WR112.check c:=by decide +kernel
theorem sumsR112:((List.range 250).map (fun j=> (WR112.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR112: adjResidualSum WR112 muR112 false 54 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR112
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
