import SphericalDesigns.Adjoint954.R074Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR074:∀c:Bool,WR074.check c:=by decide +kernel
theorem sumsR074:((List.range 250).map (fun j=> (WR074.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR074: adjResidualSum WR074 muR074 false 16 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR074
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
