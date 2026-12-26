import SphericalDesigns.Adjoint954.R028Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR028:∀c:Bool,WR028.check c:=by decide +kernel
theorem sumsR028:((List.range 250).map (fun j=> (WR028.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR028: adjResidualSum WR028 muR028 true 28 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR028
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
