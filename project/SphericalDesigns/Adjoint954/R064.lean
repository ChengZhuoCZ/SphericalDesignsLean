import SphericalDesigns.Adjoint954.R064Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR064:∀c:Bool,WR064.check c:=by decide +kernel
theorem sumsR064:((List.range 250).map (fun j=> (WR064.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR064: adjResidualSum WR064 muR064 false 6 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR064
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
