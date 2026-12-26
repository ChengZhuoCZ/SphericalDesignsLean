import SphericalDesigns.Adjoint954.R099Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR099:∀c:Bool,WR099.check c:=by decide +kernel
theorem sumsR099:((List.range 250).map (fun j=> (WR099.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR099: adjResidualSum WR099 muR099 false 41 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR099
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
