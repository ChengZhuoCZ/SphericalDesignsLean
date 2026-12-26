import SphericalDesigns.Adjoint954.R030Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR030:∀c:Bool,WR030.check c:=by decide +kernel
theorem sumsR030:((List.range 250).map (fun j=> (WR030.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR030: adjResidualSum WR030 muR030 true 30 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR030
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
