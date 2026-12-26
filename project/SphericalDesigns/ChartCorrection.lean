import SphericalDesigns.FiniteBrouwer
import SphericalDesigns.SphericalChart
open Metric
open scoped RealInnerProductSpace BigOperators
namespace SphericalDesigns.Polar
noncomputable section

lemma continuous_fm_point (l m:ℕ) (h:m≤l) :
     Continuous (fun p:Sphere2=>fm (pointDir p) l m true) :=by
  have e: l=m+(l-m):=by omega
  have eq : (fun p:Sphere2=>fm (pointDir p) l m true) = (fun p:Sphere2=>modeFun true m (l-m) p):=by
    funext p;simpa only[←e] using (test_eq_fm m (l-m) p).symm
  rw[eq];exact (modeFun true m (l-m)).continuous

lemma continuous_rval (l:ℕ) (i:HarmIdx l): Continuous (fun p:Sphere2=>rval l p i) :=by
  rcases i with ⟨⟩ | ⟨j,b⟩
  · exact continuous_const.mul (Complex.continuous_re.comp (continuous_fm_point l 0 (by omega)))
  · cases b
    · exact continuous_const.mul (Complex.continuous_re.comp (continuous_fm_point l _ (by omega)))
    · exact continuous_const.mul (Complex.continuous_im.comp (continuous_fm_point l _ (by omega)))

lemma continuous_scaledRows (t:ℕ):Continuous (scaledRows t):=by
  apply (PiLp.continuous_toLp 2 (fun _:FullIdx t=>ℝ)).comp
  exact continuous_pi fun i=>(continuous_rval (i.1.val+1) i.2).div_const _

variable {E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
/-- A true cloud produced by a linear field of tangent vectors at its fixed
seeds, moved by the sphere exponential scaled by 1/(t+1). -/
def tangentCloud {n:ℕ} (t:ℕ) (p:Fin n→Sphere2) (D:Fin n→E→L[ℝ]Ambient)
    (perp:∀i u,⟪(p i).val,D i u⟫=0) (u:E) (i:Fin n):Sphere2 :=
  exponential (p i) ((((t:ℝ)+1)⁻¹) • (D i u)) (by rw[real_inner_smul_right,perp,mul_zero])

lemma tangentCloud_initial {n:ℕ} (t:ℕ) (p:Fin n→Sphere2) (D:Fin n→E→L[ℝ]Ambient)
    (perp:∀i u,⟪(p i).val,D i u⟫=0) (i:Fin n):tangentCloud t p D perp 0 i=p i:=by
  simp only[tangentCloud,map_zero,smul_zero,exponential_initial]

lemma tangentCloud_continuous {n:ℕ} (t:ℕ) (p:Fin n→Sphere2) (D:Fin n→E→L[ℝ]Ambient)
    (perp:∀i u,⟪(p i).val,D i u⟫=0) (i:Fin n):Continuous (fun u:E=>tangentCloud t p D perp u i):=by
  apply continuous_exp_field
  exact continuous_const.smul (D i).continuous

/-- Distinct exact nodes from an acceptance inequality in the true scaled
spherical exponential chart. No separate continuity or displacement assumptions
on the charts or test polynomials. -/
theorem design_of_tangent_correction (t:ℕ) (p:Fin ((t+1)^2)→Sphere2)
    (D:Fin ((t+1)^2)→E→L[ℝ]Ambient) (perp:∀i u,⟪(p i).val,D i u⟫=0)
    (contraction:∀i u,‖D i u‖≤‖u‖) (J:E→L[ℝ]FullRows t) (R:FullRows t→L[ℝ]E)
    (ρ:ℝ) (hr:0≤ρ) (rightInv:∀v,J (R v)=v)
    (bound:∀u,‖u‖≤ρ→‖R ((∑i,scaledRows t (tangentCloud t p D perp u i))-J u)‖≤ρ)
    (gap:∀i j,i≠j→2*(ρ/((t:ℝ)+1))<dist (p i) (p j)) :HasSquareDesign t:=by
  apply finite_from_correction t (tangentCloud t p D perp) J R ρ (ρ/((t:ℝ)+1)) hr rightInv _ bound
  · simpa only [tangentCloud_initial] using gap
  · intro u hu i
    rw[tangentCloud_initial,dist_comm]
    apply (exponential_distance ..).trans
    rw[norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity),div_eq_inv_mul]
    exact mul_le_mul_of_nonneg_left ((contraction i u).trans hu) (by positivity)
  · exact continuous_finset_sum _ fun i _ => (continuous_scaledRows t).comp (tangentCloud_continuous t p D perp i)
end
end SphericalDesigns.Polar
