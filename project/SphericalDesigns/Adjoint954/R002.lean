import SphericalDesigns.Adjoint954.R002Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR002:∀c:Bool,WR002.check c:=by decide +kernel
theorem sumsR002:((List.range 250).map (fun j=> (WR002.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR002: adjResidualSum WR002 muR002 true 2 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR002
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
