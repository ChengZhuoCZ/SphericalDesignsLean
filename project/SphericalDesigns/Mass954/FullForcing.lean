import SphericalDesigns.Mass954.ResidualFit
import SphericalDesigns.Mass954.ActualPhysical
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex ExactWordConvolution Kernel.Characteristic.Direct954 SourceSolve Full EndpointMatrix
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1250000
def extMass(i:Node):ℝ:=sgn i*(trueMass (sector i) (negbin i)).re
theorem source_precision :‖extMass-exactrhs‖≤72/10^9:=by
 apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr;intro i
 change |sgn i*(trueMass (sector i) (negbin i)).re-exactrhs i|≤_
 rw[word_source,mul_div_assoc,←mul_sub,abs_mul,abs_sgn,one_mul];exact (rounded_forcing ..).le
/-- Both poles, both sectors and the full middle of the one actual mass source
are solved jointly. Every one of the 504 signed cumulative inputs is used. -/
theorem actual_projected_mass:∃u:Node→ℝ,trueOperator 4 u=extMass ∧
  ∀c (j:PhysicalSite),‖(trueMass c j+body c j u)-(numMass c j+wholeBody c j proposal)‖<1/80000:=by
 obtain ⟨u,hu,close⟩:=projected_baseline proposal extMass exactrhs trueMass numMass
   true_end_residual source_precision true_start_peak (fun c j=>(baseline_mass c j).le)
 exact ⟨u,hu,fun c j=>(close c j).trans_lt (by norm_num)⟩
#print axioms actual_projected_mass
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
