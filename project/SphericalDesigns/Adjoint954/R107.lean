import SphericalDesigns.Adjoint954.R107Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR107:∀c:Bool,WR107.check c:=by decide +kernel
theorem sumsR107:((List.range 250).map (fun j=> (WR107.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR107: adjResidualSum WR107 muR107 false 49 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR107
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
