import SphericalDesigns.Adjoint954.R050Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR050:∀c:Bool,WR050.check c:=by decide +kernel
theorem sumsR050:((List.range 250).map (fun j=> (WR050.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR050: adjResidualSum WR050 muR050 true 50 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR050
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
