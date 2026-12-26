import SphericalDesigns.SourceSolve954.Approx
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Finset Real Full ContinuousLinearMap
noncomputable section
set_option maxHeartbeats 1100000
/-- A signed recentered adjoint row is verified once, before the uncertain
columns K₀,…,K₁₅ are applied.  Real residuals are measured in the dual norm. -/
theorem adjoint_physical {p q v:E 4→L[ℝ]ℝ}{B a z:ℝ}
 (pq:‖p-q‖≤a)(row:‖q-v.comp (reference 4)‖≤z)(peak:‖v‖≤B):
 ∃R:E 4→L[ℝ]E 4,trueOperator 4*R=1 ∧ R*trueOperator 4=1 ∧
 ∀x:E 4,|p (R x)-v x|≤(a+z+B*(421/10^9))*(295/100)*‖x‖:=by
 obtain ⟨R,tR,Rt,rb,_⟩:=true50 4
 have ep:0≤B:=(norm_nonneg _).trans peak
 have app:‖v.comp (reference 4)-v.comp (trueOperator 4)‖≤B*(421/10^9):=by
  have e:v.comp (reference 4)-v.comp (trueOperator 4)=v.comp (reference 4-trueOperator 4):=by ext u;simp
  rw[e]
  exact (opNorm_comp_le ..).trans (mul_le_mul peak full_reference (norm_nonneg _) ep)
 have e:‖p-v.comp (trueOperator 4)‖≤a+z+B*(421/10^9):=by
  refine (thru _ q _).trans ?_
  exact (add_le_add pq ((thru _ (v.comp (reference 4)) _).trans (add_le_add row app))).trans (by linarith)
 refine ⟨R,tR,Rt,?_⟩;intro x
 have eq:trueOperator 4 (R x)=x:=by change (trueOperator 4*R) x=x;rw[tR];rfl
 have identity:p (R x)-v x=(p-v.comp (trueOperator 4)) (R x):=by simp[eq]
 rw[identity,←Real.norm_eq_abs,mul_assoc]
 apply ((p-v.comp (trueOperator 4)).le_opNorm _).trans
 exact mul_le_mul e ((R.le_opNorm x).trans (mul_le_mul_of_nonneg_right rb (norm_nonneg _))) (norm_nonneg _) ((norm_nonneg _).trans e)
/-- This estimate only blurs the uncertainty in each finite Fourier coefficient.
The actual signed products on the right are computed before taking absolute
values; this preserves correlations between equally generated columns. -/
theorem signed_stencil {α β:Type*}[Fintype α][Fintype β]
 (w:α→ℝ)(a b:α→β→ℝ)(z:β→ℝ)(u:α→ℝ)(δ:α→β→ℝ)
 (cells:∀i j,|a i j-b i j|≤δ i j):
 |∑i,w i*(u i+∑j,a i j*z j) -
 ((∑i,w i*u i)+∑j,(∑i,w i*b i j)*z j)|≤
 ∑j,(∑i,|w i| * δ i j)*|z j|:=by
 have eq:(∑i,w i*(u i+∑j,a i j*z j))-((∑i,w i*u i)+∑j,(∑i,w i*b i j)*z j)=
    ∑j,∑i,(w i*(a i j-b i j))*z j:=by
  simp_rw[mul_add,mul_sum];rw[sum_add_distrib,add_sub_add_left_eq_sub,sum_comm]
  simp_rw[sum_mul];rw[←sum_sub_distrib];apply sum_congr rfl;intro j _;rw[←sum_sub_distrib]
  apply sum_congr rfl;intro i _;ring
 rw[eq]
 apply (abs_sum_le_sum_abs ..).trans;apply sum_le_sum;intro j _
 apply (abs_sum_le_sum_abs ..).trans;rw[sum_mul];apply sum_le_sum;intro i _
 simp only[abs_mul];exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (cells i j) (abs_nonneg _)) (abs_nonneg _)
#print axioms adjoint_physical
#print axioms signed_stencil
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
