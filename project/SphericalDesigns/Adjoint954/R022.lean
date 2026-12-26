import SphericalDesigns.Adjoint954.R022Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR022:∀c:Bool,WR022.check c:=by decide +kernel
theorem sumsR022:((List.range 250).map (fun j=> (WR022.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR022: adjResidualSum WR022 muR022 true 22 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR022
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
