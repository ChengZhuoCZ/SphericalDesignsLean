import SphericalDesigns.Adjoint954.R081Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR081:∀c:Bool,WR081.check c:=by decide +kernel
theorem sumsR081:((List.range 250).map (fun j=> (WR081.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR081: adjResidualSum WR081 muR081 false 23 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR081
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
