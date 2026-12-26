import SphericalDesigns.Adjoint954.R062Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR062:∀c:Bool,WR062.check c:=by decide +kernel
theorem sumsR062:((List.range 250).map (fun j=> (WR062.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR062: adjResidualSum WR062 muR062 false 4 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR062
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
