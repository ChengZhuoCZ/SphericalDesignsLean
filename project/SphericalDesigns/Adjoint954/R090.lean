import SphericalDesigns.Adjoint954.R090Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR090:∀c:Bool,WR090.check c:=by decide +kernel
theorem sumsR090:((List.range 250).map (fun j=> (WR090.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR090: adjResidualSum WR090 muR090 false 32 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR090
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
