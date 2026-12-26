import SphericalDesigns.Adjoint954.R097Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR097:∀c:Bool,WR097.check c:=by decide +kernel
theorem sumsR097:((List.range 250).map (fun j=> (WR097.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR097: adjResidualSum WR097 muR097 false 39 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR097
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
