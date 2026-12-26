import SphericalDesigns.Adjoint954.R075Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR075:∀c:Bool,WR075.check c:=by decide +kernel
theorem sumsR075:((List.range 250).map (fun j=> (WR075.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR075: adjResidualSum WR075 muR075 false 17 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR075
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
