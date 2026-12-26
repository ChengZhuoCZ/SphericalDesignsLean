import SphericalDesigns.Adjoint954.R039Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR039:∀c:Bool,WR039.check c:=by decide +kernel
theorem sumsR039:((List.range 250).map (fun j=> (WR039.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR039: adjResidualSum WR039 muR039 true 39 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR039
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
