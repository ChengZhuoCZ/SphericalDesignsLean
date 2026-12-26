import SphericalDesigns.Dense.Funds

/-! A single correction of all invariant rows. The fixed point belongs
to the range of the actual adjoint, so each reflection symmetry will
hold for the final cloud. -/
namespace SphericalDesigns.Dense
open Real Finset Polar CanonicalRight Metric
open scoped RealInnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
variable {A : Chart} {D F : Data} {ps : List Plan} {t : ℕ}

def InitialBound (t : ℕ) (A : Chart) :=
  ∀ y : Rows t, ⟪y,initial t A⟫ ≤ 3/10000*‖y‖+surcharge A y

lemma Ready.self_map (z : Ready A D F ps) (e : A.L=t+1) (u : InitialBound t A)
    (w : Move A) (a : ‖w‖ ≤ radius A) :
    ‖solve (jacobian t A) (cloud t w-jacobian t A w)‖ ≤ radius A := by
  apply exact_dual _ (z.unit e) _ (layout z.geo).radius_pos.le
  intro y
  have b := (taylor (layout z.geo) e w).trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (norm_nonneg _) a 2) (by positivity))
  have c := (real_inner_le_norm y _).trans (mul_le_mul_of_nonneg_left b (norm_nonneg _))
  rw [inner_sub_right,inner_sub_right] at c
  apply le_trans _ (z.funded e y)
  rw [inner_sub_right]
  linarith only [u y,c,mul_le_mul_of_nonneg_right (allowance_le A) (norm_nonneg y)]

theorem Ready.correct (z : Ready A D F ps) (e : A.L=t+1) (u : InitialBound t A) :
    ∃ y : Rows t, ‖pullback A y‖ ≤ radius A ∧ cloud t (pullback A y)=0 := by
  let J := jacobian t A
  let B := closedBall (0:Move A) (radius A)
  let H : C(B,B) := ⟨fun w => ⟨-solve J (cloud t w.val-J w.val),by
      simpa only [B,J,mem_closedBall,dist_zero_right,norm_neg] using
        z.self_map e u w.val (by simpa only [B,mem_closedBall,dist_zero_right] using w.property)⟩,
    by
      have cc := cloud_cont t A
      exact ((((solve J).continuous.comp
        ((cc.comp continuous_subtype_val).sub (J.continuous.comp continuous_subtype_val))).neg).subtype_mk _)⟩
  obtain ⟨w,fix⟩ := brouwer_fixed_point B (convex_closedBall ..)
    (isCompact_closedBall ..) ⟨0,mem_closedBall_self (layout z.geo).radius_pos.le⟩ H
  have eq : w.val = -solve J (cloud t w.val-J w.val) := (congrArg Subtype.val fix).symm
  let y := -(Ring.inverse (CanonicalRight.gram J)) (cloud t w.val-J w.val)
  have k : pullback A y = w.val := by
    rw [←transpose (layout z.geo)]
    change (J†) (-_) = _
    rw [map_neg]
    exact eq.symm
  refine ⟨y,?_⟩
  rw [k]
  refine ⟨by simpa only [B,mem_closedBall,dist_zero_right] using w.property,?_⟩
  exact zero_at_fixed_point J.toLinearMap (solve J).toLinearMap (cloud t)
    (solves J (z.unit e)) eq

end
end SphericalDesigns.Dense
