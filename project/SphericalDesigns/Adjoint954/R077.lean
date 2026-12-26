import SphericalDesigns.Adjoint954.R077Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR077:∀c:Bool,WR077.check c:=by decide +kernel
theorem sumsR077:((List.range 250).map (fun j=> (WR077.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR077: adjResidualSum WR077 muR077 false 19 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR077
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
