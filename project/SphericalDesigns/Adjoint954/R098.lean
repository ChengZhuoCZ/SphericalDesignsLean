import SphericalDesigns.Adjoint954.R098Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR098:∀c:Bool,WR098.check c:=by decide +kernel
theorem sumsR098:((List.range 250).map (fun j=> (WR098.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR098: adjResidualSum WR098 muR098 false 40 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR098
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
