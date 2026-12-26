import SphericalDesigns.Adjoint954.R055Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR055:∀c:Bool,WR055.check c:=by decide +kernel
theorem sumsR055:((List.range 250).map (fun j=> (WR055.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR055: adjResidualSum WR055 muR055 true 55 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR055
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
