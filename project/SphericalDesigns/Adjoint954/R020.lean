import SphericalDesigns.Adjoint954.R020Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR020:∀c:Bool,WR020.check c:=by decide +kernel
theorem sumsR020:((List.range 250).map (fun j=> (WR020.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR020: adjResidualSum WR020 muR020 true 20 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR020
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
