import SphericalDesigns.TrueMotionBounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
open Metric
open scoped RealInnerProductSpace BigOperators
namespace SphericalDesigns.Polar
noncomputable section

theorem Frame.circle_dist (F:Frame) (s v:ℝ) : dist (F.circle s) (F.circle v) ≤ |s-v| :=by
  change dist (F.atAmbient s) (F.atAmbient v)≤_
  rw [dist_eq_norm]
  apply (sq_le_sq₀ (norm_nonneg _) (abs_nonneg _)).mp
  rw[norm_sub_sq_real,F.inner_at,show ‖F.atAmbient s‖=1 from mem_sphere_zero_iff_norm.mp (F.circle s).property,
    show ‖F.atAmbient v‖=1 from mem_sphere_zero_iff_norm.mp (F.circle v).property,sq_abs]
  have hs:=Real.sin_sq_eq_half_sub ((s-v)/2)
  rw[show 2*((s-v)/2)=s-v by ring] at hs
  have hb:=Real.sin_sq_le_sq (x:=(s-v)/2)
  nlinarith

/-- Exact ambient distance displacement bound for each node in the scale 1/L chart. -/
theorem Frame.circle_motion (F:Frame) (t:ℕ) (x v:ℝ):
    dist (F.circle (scaleL t v+x)) (F.circle x) ≤ |v|/((t:ℝ)+1) :=by
  simpa [scaleL,abs_div,abs_of_pos (show 0<(t:ℝ)+1 by positivity)]
    using F.circle_dist (scaleL t v+x) x

/-- Delete m=0 by an ordinary Euclidean coordinate projection; no estimate degrades. -/
def projectOsc (t:ℕ) (v:FullRows t):FullRows t :=
  WithLp.toLp 2 (fun i=>match i.2 with | .inl _=>0 | .inr _=>v i)
theorem projectOsc_contract (t:ℕ) (v:FullRows t):‖projectOsc t v‖≤‖v‖ :=by
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw[EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
  apply Finset.sum_le_sum
  rintro ⟨j,⟨⟩|m⟩ _
  · simp [projectOsc]; positivity
  · exact le_rfl

/-- Taylor bound for the actual nonzonal residual of an arbitrary moving cloud:
all nodes, all harmonics, real derivatives, and the l(l+1) factors. -/
theorem true_Taylor_cloud {n:ℕ} (t:ℕ) (F:Fin n→Frame) (x v:Fin n→ℝ) :
    ‖projectOsc t ((∑ i,curveRows (F i) t (x i) (v i) 1)-
       (∑ i,curveRows (F i) t (x i) (v i) 0)-
       (∑ i,curveRowsD (F i) t (x i) (v i) 0))‖≤
      Real.sqrt 3/8*(∑ i,(v i)^2) :=by
  apply (projectOsc_contract ..).trans
  exact cloud_taylor_remainder _ _ _ v (fun i s=>(curveRowsDerivs (F i) t (x i) (v i) s).1)
    (fun i s=>(curveRowsDerivs (F i) t (x i) (v i) s).2)
    (fun i s _=>true_Hessian_norm (F i) t (x i) (v i) s)
end
end SphericalDesigns.Polar
