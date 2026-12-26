import SphericalDesigns.FullPole.Inverse
import SphericalDesigns.LatitudePoleNormalization
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
open Real Finset EndpointMatrix Matrix PoleNormalization
noncomputable section
set_option maxHeartbeats 1500000
/-- Physical interior propagation followed by the rigorously inverted exterior replacement. -/
def sourceAt {z:Fin 50}(row:E z→L[ℝ]ℝ)(near outside:E z)(R:E z→L[ℝ]E z)(baseline:ℝ):ℝ:=
 baseline+row near+row (R outside)
/-- Centering at the selected pole is a signed linear operation, applied before taking
absolute values. This does not identify the two pole residuals. -/
def centeredAt {z:Fin 50}(row pole:E z→L[ℝ]ℝ)(v:ℝ):E z→L[ℝ]ℝ:=row-v • pole
lemma centered_eval {z:Fin 50}(row pole:E z→L[ℝ]ℝ)(v:ℝ)(x:E z):
 centeredAt row pole v x=row x-v*pole x:=by simp[centeredAt]
lemma projected_residual {z:Fin 50}{R:E z→L[ℝ]E z}{row:E z→L[ℝ]ℝ}
 (h:‖R-sixth z‖≤5/1000000)(out:E z):
 |row (R out)-row (sixth z out)|≤‖row‖*(5/1000000)*‖out‖:=by
 have eq:row (R out)-row (sixth z out)=row ((R-sixth z) out):=by simp
 rw[eq,←Real.norm_eq_abs,mul_assoc]
 exact (row.le_opNorm _).trans (mul_le_mul_of_nonneg_left
   (((R-sixth z).le_opNorm out).trans (mul_le_mul_of_nonneg_right h (norm_nonneg _))) (norm_nonneg _))
theorem physical_centered_action (z:Fin 50):
 ∃R:E z→L[ℝ]E z,trueOperator z*R=1 ∧ R*trueOperator z=1 ∧
 ∀(row pole:E z→L[ℝ]ℝ)(v baseline baseline₀:ℝ)(near outer:E z),
 |(sourceAt row near outer R baseline-v*sourceAt pole near outer R baseline₀)-
   sourceAt (centeredAt row pole v) near outer (sixth z) (baseline-v*baseline₀)|≤
 ‖centeredAt row pole v‖*(5/1000000)*‖outer‖:=by
 obtain ⟨R,h1,h2,_,h⟩:=true50 z
 refine ⟨R,h1,h2,?_⟩;intro row pole v a b x y
 have d:=projected_residual (row:=centeredAt row pole v) h y
 have eq:(sourceAt row x y R a-v*sourceAt pole x y R b)-
   sourceAt (centeredAt row pole v) x y (sixth z) (a-v*b)=
   centeredAt row pole v (R y)-centeredAt row pole v (sixth z y):=by
     simp only[sourceAt,centered_eval];ring
 rw[eq];exact d
/-- Exact component formula for the sharp tracker. X,Y are independent northern and
southern baseline residuals; μ is any fixed recentering factor. -/
theorem physical_patch_centered(d b row remoteRow X Y target₀ target₁ F μ:ℝ):
 F+patch d b row remoteRow (target₀-X) (target₁-Y)=
   (F-μ*X)+μ*target₀+(direct d b row remoteRow-μ)*(target₀-X)+
      remote d b row remoteRow*(target₁-Y):=by unfold patch;ring
#print axioms physical_centered_action
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
