import SphericalDesigns.Adjoint954.R054Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR054:∀c:Bool,WR054.check c:=by decide +kernel
theorem sumsR054:((List.range 250).map (fun j=> (WR054.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR054: adjResidualSum WR054 muR054 true 54 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR054
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
