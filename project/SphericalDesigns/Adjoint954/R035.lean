import SphericalDesigns.Adjoint954.R035Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR035:∀c:Bool,WR035.check c:=by decide +kernel
theorem sumsR035:((List.range 250).map (fun j=> (WR035.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR035: adjResidualSum WR035 muR035 true 35 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR035
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
