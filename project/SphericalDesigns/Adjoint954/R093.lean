import SphericalDesigns.Adjoint954.R093Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR093:∀c:Bool,WR093.check c:=by decide +kernel
theorem sumsR093:((List.range 250).map (fun j=> (WR093.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR093: adjResidualSum WR093 muR093 false 35 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR093
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
