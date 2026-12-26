import SphericalDesigns.Adjoint954.R016Data
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
open ExactWordConvolution Finset
set_option maxHeartbeats 9000000
set_option maxRecDepth 65536
theorem checkR016:∀c:Bool,WR016.check c:=by decide +kernel
theorem sumsR016:((List.range 250).map (fun j=> (WR016.w j).natAbs)).sum≤60*10^12:=by decide +kernel
theorem residR016: adjResidualSum WR016 muR016 true 16 ≤ 70*2^20*2^48:=by decide +kernel
#print axioms residR016
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve.DualTable
