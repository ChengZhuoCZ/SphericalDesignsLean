import SphericalDesigns.Box954.JointFrame
import SphericalDesigns.Box954.PhysicalAdjoint
import SphericalDesigns.Box954.TrueZonalFixed
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
open scoped InnerProductSpace InnerProduct
noncomputable section
def actualFrame(q:chartCell)(y:OscRows 953):ℝ:=∑i:CloudVertex,
 ((rawProbe q y (i,true)-fieldMean (rawProbe q y) i.1 i.2)^2+rawProbe q y (i,false)^2)
/-- Remaining two estimates, respectively the frame and consistent signed seed
dual for the same actual ring cloud. This is only a criterion, not the
unconditional spherical-design theorem. Zonal fixed points and separation
for these inputs are not hypotheses. -/
theorem actual_frame_suffices
 (lower:∀(q:chartCell)(y:OscRows 953),(17/10000:ℝ)*‖y‖^2≤actualFrame q y)
 (seed:∀(q:chartCell)(y:OscRows 953),⟪y,seedValue q⟫_ℝ≤
  (0.034+0.0001/sqrt 0.0017)*sqrt (actualFrame q y)):HasSquareDesign 953:=by
 have id(q:chartCell)(y:OscRows 953):‖((chartJ q)†) y‖^2=actualFrame q y:=true_frame_identity q y
 apply full_of_spec_and_seed GuardTable.checked
 · intro q y
   apply (sq_le_sq₀ (mul_nonneg (sqrt_nonneg _) (norm_nonneg _)) (norm_nonneg _)).mp
   rw[mul_pow,sq_sqrt (by norm_num),id]
   rw[show (0.0017:ℝ)=17/10000 by norm_num]
   exact lower q y
 · intro q y
   simpa only[←id q y,sqrt_sq (norm_nonneg _)] using seed q y
#print axioms actual_frame_suffices
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
