import SphericalDesigns.Adjoint954.R032Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR032:∀c:Bool,WR032.check c:=by decide +kernel
theorem sumsR032:((List.range 250).map (fun j=> (WR032.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR032: adjResidualSum WR032 muR032 true 32 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR032
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
