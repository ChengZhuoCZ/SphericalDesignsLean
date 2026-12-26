import SphericalDesigns.Adjoint954.R015Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR015:∀c:Bool,WR015.check c:=by decide +kernel
theorem sumsR015:((List.range 250).map (fun j=> (WR015.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR015: adjResidualSum WR015 muR015 true 15 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR015
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
