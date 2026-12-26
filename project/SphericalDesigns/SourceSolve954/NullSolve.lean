import SphericalDesigns.SourceSolve954.ABounds
import SphericalDesigns.SourceSolve954.NullBinding
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Full Finset Real Complex Wide
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
theorem null_full_solve:
 ∃u:Node→ℝ,trueOperator 4 u=wrappedPulse ∧ ‖u-northExtend (sol Av)‖≤67/10^9:=by
 obtain ⟨u,hu,e⟩:=source_verified Aresidual_final null_rhs Apeak
 exact ⟨u,hu,e.trans (by norm_num)⟩
#print axioms null_full_solve
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
