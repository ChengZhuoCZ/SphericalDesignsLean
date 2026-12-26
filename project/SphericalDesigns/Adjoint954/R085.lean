import SphericalDesigns.Adjoint954.R085Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR085:∀c:Bool,WR085.check c:=by decide +kernel
theorem sumsR085:((List.range 250).map (fun j=> (WR085.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR085: adjResidualSum WR085 muR085 false 27 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR085
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
