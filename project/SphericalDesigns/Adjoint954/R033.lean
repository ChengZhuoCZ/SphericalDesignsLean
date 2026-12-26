import SphericalDesigns.Adjoint954.R033Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR033:∀c:Bool,WR033.check c:=by decide +kernel
theorem sumsR033:((List.range 250).map (fun j=> (WR033.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR033: adjResidualSum WR033 muR033 true 33 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR033
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
