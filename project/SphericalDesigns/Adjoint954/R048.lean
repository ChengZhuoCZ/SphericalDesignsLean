import SphericalDesigns.Adjoint954.R048Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR048:∀c:Bool,WR048.check c:=by decide +kernel
theorem sumsR048:((List.range 250).map (fun j=> (WR048.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR048: adjResidualSum WR048 muR048 true 48 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR048
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
