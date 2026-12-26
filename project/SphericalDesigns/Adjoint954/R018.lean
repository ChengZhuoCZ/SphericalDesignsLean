import SphericalDesigns.Adjoint954.R018Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR018:∀c:Bool,WR018.check c:=by decide +kernel
theorem sumsR018:((List.range 250).map (fun j=> (WR018.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR018: adjResidualSum WR018 muR018 true 18 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR018
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
