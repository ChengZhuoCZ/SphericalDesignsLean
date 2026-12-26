import SphericalDesigns.Adjoint954.R071Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR071:∀c:Bool,WR071.check c:=by decide +kernel
theorem sumsR071:((List.range 250).map (fun j=> (WR071.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR071: adjResidualSum WR071 muR071 false 13 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR071
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
