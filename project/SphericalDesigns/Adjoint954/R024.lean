import SphericalDesigns.Adjoint954.R024Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR024:∀c:Bool,WR024.check c:=by decide +kernel
theorem sumsR024:((List.range 250).map (fun j=> (WR024.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR024: adjResidualSum WR024 muR024 true 24 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR024
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
