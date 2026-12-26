import SphericalDesigns.Adjoint954.R067Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR067:∀c:Bool,WR067.check c:=by decide +kernel
theorem sumsR067:((List.range 250).map (fun j=> (WR067.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR067: adjResidualSum WR067 muR067 false 9 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR067
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
