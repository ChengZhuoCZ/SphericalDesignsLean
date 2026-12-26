import SphericalDesigns.Adjoint954.R044Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR044:∀c:Bool,WR044.check c:=by decide +kernel
theorem sumsR044:((List.range 250).map (fun j=> (WR044.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR044: adjResidualSum WR044 muR044 true 44 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR044
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
