import SphericalDesigns.Adjoint954.R092Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR092:∀c:Bool,WR092.check c:=by decide +kernel
theorem sumsR092:((List.range 250).map (fun j=> (WR092.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR092: adjResidualSum WR092 muR092 false 34 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR092
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
