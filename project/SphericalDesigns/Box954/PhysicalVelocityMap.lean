import SphericalDesigns.Box954.FamilyContinuity
import SphericalDesigns.SourceSolve954.Rows
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Complex Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1450000
variable {T:Type*}[TopologicalSpace T]
theorem continuous_body_on(r:Bool)(j:ℤ)(u:T→Node→ℝ)(hu:Continuous u){B:ℝ}(bound:∀x,‖u x‖≤B):
 Continuous (fun x=>body r j (u x)):=by
 have part(c:Bool):Continuous (fun x=>action r c (liftInput j (u x) c)):=by
  have sumK:Summable (fun k:ℤ=>‖genuine r c k‖):=by
   apply Operator.absolute (M:=Operator.tailM 8 5)
   intro k nk;unfold genuine Operator.physCoeff
   simpa only[Int.cast_neg,abs_neg] using Operator.genuine_decay r c 4 (-k) (neg_ne_zero.mpr nk)
  unfold action
  refine continuous_tsum ?_ (sumK.mul_right B) ?_
  · intro k
    apply continuous_const.mul
    unfold liftInput;cases h:lookupN j c k with
    | none=> simp only[h];exact continuous_const
    | some i=> simp only[h];exact Complex.continuous_ofReal.comp (continuous_const.mul ((continuous_apply i).comp hu))
  · intro k x;rw[norm_mul];exact mul_le_mul_of_nonneg_left ((lift_bound j (u x) c k).trans (bound x)) (norm_nonneg _)
 exact (part true).add (part false)
namespace AtSite
variable(P:T→(j:Fin 504)→AtSite j)(H:FamilyCharts P)
include H
theorem cont_exteriorNL(total:∀x,(∑j:Fin 504,(P x j).E)≤(85/1000:ℝ)^2):
 Continuous (fun x=>exteriorNL (P x)):=by
 apply continuous_pi;intro i
 apply continuous_const.mul
 exact Complex.continuous_re.comp (cont_actualNL P H total _ _)
/-- A single bounded linear inverse, independent of the chart and motion,
serves every trial.  The nonlinear exterior solution is continuous even
when an individual tangent displacement vanishes. -/
theorem one_continuous_exterior(total:∀x,(∑j:Fin 504,(P x j).E)≤(85/1000:ℝ)^2):
 ∃u:T→Node→ℝ,Continuous u ∧ (∀x,trueOperator 4 (u x)=exteriorNL (P x)) ∧
 ∀x,‖u x‖≤(295/100)*‖exteriorNL (P x)‖:=by
 obtain ⟨R,hr,_,cap,_⟩:=true50 4
 refine ⟨fun x=>R (exteriorNL (P x)),R.continuous.comp (cont_exteriorNL P H total),?_,?_⟩
 · intro x;change (trueOperator 4*R) (exteriorNL (P x))=_;rw[hr];rfl
 · intro x;exact (R.le_opNorm _).trans (mul_le_mul_of_nonneg_right cap (norm_nonneg _))
#print axioms continuous_body_on
#print axioms one_continuous_exterior
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
