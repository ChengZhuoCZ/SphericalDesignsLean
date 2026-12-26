import SphericalDesigns.Adjoint954.R056Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR056:∀c:Bool,WR056.check c:=by decide +kernel
theorem sumsR056:((List.range 250).map (fun j=> (WR056.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR056: adjResidualSum WR056 muR056 true 56 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR056
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
