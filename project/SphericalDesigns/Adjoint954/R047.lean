import SphericalDesigns.Adjoint954.R047Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR047:∀c:Bool,WR047.check c:=by decide +kernel
theorem sumsR047:((List.range 250).map (fun j=> (WR047.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR047: adjResidualSum WR047 muR047 true 47 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR047
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
