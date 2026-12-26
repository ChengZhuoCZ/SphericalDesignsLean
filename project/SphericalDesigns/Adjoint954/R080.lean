import SphericalDesigns.Adjoint954.R080Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR080:∀c:Bool,WR080.check c:=by decide +kernel
theorem sumsR080:((List.range 250).map (fun j=> (WR080.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR080: adjResidualSum WR080 muR080 false 22 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR080
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
