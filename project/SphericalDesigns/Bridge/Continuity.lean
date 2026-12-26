import SphericalDesigns.Bridge.Nonlinear

/-! Joint continuity of the full nonlinear correction on the product box. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude SphericalDesigns.Mask.Tail
open Latitude.PhysicalMass954 (latitudeAfter continuous_latitudeAfter)
noncomputable section
set_option maxHeartbeats 1300000
variable {L n : ℕ} {i : Fin 26}
    {T : Type*} [TopologicalSpace T] {X Y : T → ℕ → ℝ} {w : T → Motion.space L n i}

lemma source_cont (lp : 0 < (L:ℝ)) (hx : Motion.Coordinates n X) (hy : Motion.Coordinates n Y)
    (hw : Continuous w) (j : Fin n) (b : ℕ) :
    Continuous fun t => source (X t) (Y t) (w t) j b := by
  have d (a : Vertex L n i) : Continuous fun t => displacement (X t) (Y t) (w t) a := by
    have c := continuous_latitudeAfter L (Motion.angle_cont hx hy a)
      ((Motion.coord_cont a true).comp hw) ((Motion.coord_cont a false).comp hw)
    have e (t : T) : displacement (X t) (Y t) (w t) a =
        L * latitudeAfter L (Motion.angle (X t) (Y t) a) ((w t).val (a,true)) ((w t).val (a,false)) -
          centerAt L (2*n+1) a.1.val := by
      rw [← moved_scaled lp,add_sub_cancel_left]
    simp_rw [e]
    exact (continuous_const.mul c).sub continuous_const
  have h : Continuous fun t => linearAt L n i (X t) (Y t) j b := by
    have x := hx j
    have y := hy j
    simp only [linearAt,originLinear,varianceInput,Counts.z]
    split_ifs <;> fun_prop
  simp_rw [coefficient]
  exact ((continuous_finset_sum _ (fun a _ => (d ⟨j,a⟩).pow b)).div_const _).sub h

theorem continuous_nonlinear (g : Grid L n i) (hx : Motion.Coordinates n X)
    (hy : Motion.Coordinates n Y) (hw : Continuous w)
    (B : ∀ t, InCells i n (X t) (Y t)) (W : ∀ t, ‖w t‖ ≤ 85/1000) :
    Continuous fun t => nonlinear (X t) (Y t) (w t) := by
  have c (b : ℕ) : Continuous fun t => piece (X t) (Y t) (w t) b :=
    (convolve n n (coeffs (powerFn (ratio L n) b))).toContinuousLinearMap.continuous.comp
      (continuous_pi (fun j => source_cont g.positive hx hy hw j (b+1)))
  have e (t : T) : nonlinear (X t) (Y t) (w t) =
      (∑ b ∈ range 15, piece (X t) (Y t) (w t) b) +
      ∑' b, piece (X t) (Y t) (w t) (b+15) :=
    ((has_nonlinear g (B t) (W t)).summable.sum_add_tsum_nat_add 15).symm
  simp_rw [e]
  refine (continuous_finset_sum _ (fun b _ => c b)).add
    (continuous_tsum (fun b => c (b+15)) Beta.real_tail.1 ?_)
  intro b t
  rw [Nat.add_comm b 15]
  exact piece_bound g (B t) (W t) b

end
end SphericalDesigns.Construction.Bridge
