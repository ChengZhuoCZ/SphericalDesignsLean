import SphericalDesigns.TriangularRows
import SphericalDesigns.Box954.SixSources
import SphericalDesigns.Box954.PhysicalFourier
import SphericalDesigns.Box954.FrameCriterion
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar Initial.Lanes
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 900000
lemma complexRows_injective {t:ℕ}{v w:OscRows t}(h:∀ d m,complexTest v d m=complexTest w d m):v=w:=by
 ext ⟨d,m,b⟩
 cases b with
 |false=>exact congrArg Complex.re (h d m)
 |true=>exact congrArg Complex.im (h d m)
def sixVector(q:chartCell):OscRows 953:=packRates 953 (firstSix q)
def residualVector(q:chartCell):OscRows 953:=packRates 953 (remainderSix q)
theorem physical_seed_split(q:chartCell):seedValue q=sixVector q+residualVector q:=by
 apply complexRows_injective
 intro d m
 have h:=concrete_source_component q d m
 dsimp only at h;rw[←original_seed_alias] at h
 change complexTest (seedValue q) d m=chartResidual q (m.val+1) (d.val+1) at h
 rw[h,six_decomposition]
 change _ = complexTest (sixVector q+residualVector q) d m
 rw[←pack_read 953 (firstSix q) d m,←pack_read 953 (remainderSix q) d m]
 apply Complex.ext <;>rfl
theorem residual_vector_small(q:chartCell):‖residualVector q‖<1/10000:=by
 apply (sq_lt_sq₀ (norm_nonneg _) (by norm_num)).mp
 rw[residualVector,norm_pack];exact all_but_six q
/-- Only the six actual dual inputs remain after the (ordinary) frame estimate;
the other 947 positive frequencies and the proper divisor contributions of
all six retained frequencies enter through an unconditional norm estimate. -/
theorem from_six_actual (lower:∀(q:chartCell)(y:OscRows 953),(17/10000:ℝ)*‖y‖^2≤actualFrame q y)
 (sixDual:∀(q:chartCell)(y:OscRows 953),⟪y,sixVector q⟫≤(34/1000)*sqrt (actualFrame q y)):
 HasSquareDesign 953:=by
 apply actual_frame_suffices lower
 intro q y
 let E:=actualFrame q y
 have N:0≤E:=(mul_nonneg (by norm_num) (sq_nonneg _)).trans (lower q y)
 have p:0<sqrt (0.0017:ℝ):=sqrt_pos.mpr (by norm_num)
 have rootN:=sq_sqrt N
 have rootp:=sq_sqrt (show (0:ℝ)≤0.0017 by norm_num)
 have norm:(sqrt 0.0017)*‖y‖≤sqrt E:=by
  apply (sq_le_sq₀ (mul_nonneg p.le (norm_nonneg _)) (sqrt_nonneg _)).mp
  rw[mul_pow,rootp,rootN,show (0.0017:ℝ)=17/10000 by norm_num];exact lower q y
 have nd:‖y‖≤sqrt E/sqrt 0.0017:=(le_div_iff₀ p).mpr (by rw[mul_comm];exact norm)
 have scaled:=mul_le_mul_of_nonneg_right nd (show 0≤(1/10000:ℝ) by norm_num)
 rw[physical_seed_split,inner_add_right]
 have res:⟪y,residualVector q⟫≤‖y‖*(1/10000):=(real_inner_le_norm ..).trans (mul_le_mul_of_nonneg_left (residual_vector_small q).le (norm_nonneg _))
 have s:=sixDual q y
 change _≤(0.034+0.0001/sqrt 0.0017)*sqrt E
 calc _ ≤ (34/1000)*sqrt E + ‖y‖*(1/10000):=add_le_add s res
      _ ≤ (34/1000)*sqrt E+(sqrt E/sqrt 0.0017)*(1/10000):=add_le_add_left scaled _
      _ = _:=by norm_num <;>ring
#print axioms residual_vector_small
#print axioms from_six_actual
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
