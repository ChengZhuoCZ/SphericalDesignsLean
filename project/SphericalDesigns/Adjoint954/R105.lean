import SphericalDesigns.Adjoint954.R105Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR105:∀c:Bool,WR105.check c:=by decide +kernel
theorem sumsR105:((List.range 250).map (fun j=> (WR105.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR105: adjResidualSum WR105 muR105 false 47 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR105
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
