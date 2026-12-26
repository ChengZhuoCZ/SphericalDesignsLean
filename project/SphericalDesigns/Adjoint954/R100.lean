import SphericalDesigns.Adjoint954.R100Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR100:∀c:Bool,WR100.check c:=by decide +kernel
theorem sumsR100:((List.range 250).map (fun j=> (WR100.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR100: adjResidualSum WR100 muR100 false 42 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR100
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
