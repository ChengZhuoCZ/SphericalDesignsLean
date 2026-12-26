import SphericalDesigns.Adjoint954.R025Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR025:∀c:Bool,WR025.check c:=by decide +kernel
theorem sumsR025:((List.range 250).map (fun j=> (WR025.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR025: adjResidualSum WR025 muR025 true 25 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR025
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
