import SphericalDesigns.Adjoint954.R036Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR036:∀c:Bool,WR036.check c:=by decide +kernel
theorem sumsR036:((List.range 250).map (fun j=> (WR036.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR036: adjResidualSum WR036 muR036 true 36 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR036
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
