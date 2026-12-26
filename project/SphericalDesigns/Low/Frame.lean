import SphericalDesigns.Low.Components

/-! Conditional reduction of the complete frame estimate to the polar
comparisons for the two real channels of each low order. -/
namespace SphericalDesigns.Construction.Low
open Real Finset Staggered Orders SphericalDesigns.Mask.Tail
open SphericalDesigns.Polar (OscRows)
noncomputable section
set_option maxHeartbeats 1250000

variable {L n t : ℕ} {row : Fin 26} {a b X Y : ℕ → ℝ}

theorem reserve_bound (g : Counts.Grid L n row) (large : 1000 ≤ L)
    (D : SiteBounds L n a b) (lt : t < L) (y : OscRows t) (j : Fin t) (low : order j < 310)
    (h : Close (index (order j)) L n a b)
    {R I N J : Bool → ℝ}
    (re : ArcTest L n row a b j.val (realPart L (coeff y j)) R N)
    (im : ArcTest L n row a b j.val (imagPart L (coeff y j)) I J) :
    17/10000*part y j + (R false+R true + (I false+I true)) ≤
      scores L n (Counts.q L n row) (Counts.p L n row) a b y j := by
  have top : j.val+1+width j < L := by unfold width; omega
  have f := to_square_sum g large h low top _ re
  have u := to_square_sum g large h low top _ im
  rw [scores_eq g D,part,←scaled_sum (by omega : 0 < L)]
  rw [mul_add,add_add_add_comm]
  exact add_le_add f u

def PolarTests (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (t : ℕ) : Prop :=
  ∀ j : Fin t, order j < 310 → ∀ v : Fin (width j+1) → ℝ,
    ∃ R N : Bool → ℝ, (∀ s, 0 ≤ R s) ∧ ArcTest L n row a b j.val v R N

theorem each_order (g : Counts.Grid L n row) (large : 1000 ≤ L)
    (grid : FrameGrid L n (Counts.q L n row) (Counts.p L n row) a b)
    (lt : t < L) (c : ∀ i, Close i L n a b)
    (test : PolarTests L n row a b t) (y : OscRows t) (j : Fin t) :
    17/10000*part y j ≤ scores L n (Counts.q L n row) (Counts.p L n row) a b y j := by
  rcases lt_or_ge (order j) 310 with low|high
  · obtain ⟨R,N,r,h⟩ := test j low (realPart L (coeff y j))
    obtain ⟨I,J,s,k⟩ := test j low (imagPart L (coeff y j))
    exact (le_add_of_nonneg_right (add_nonneg (add_nonneg (r _) (r _))
      (add_nonneg (s _) (s _)))).trans (reserve_bound g large grid.sites lt y j low (c _) h k)
  · exact (mul_le_mul_of_nonneg_right (by norm_num) (part_nonneg y j)).trans
      (grid.high lt y j high)

theorem frame (g : Counts.Grid L n row) (large : 1000 ≤ L)
    (B : Counts.InCells row n X Y)
    (test : PolarTests L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) (L-1)) (y : OscRows (L-1)) :
    17/10000*‖y‖^2 ≤ Counts.samples L n row X Y y := by
  unfold Counts.samples
  refine le_trans ?_ (scores_lower (by omega) y _ _ (fun _ _ => abs_one) (fun _ h => g.phases h))
  rw [←parts,mul_sum]
  exact sum_le_sum fun j _ => each_order g large (g.frame B) (by omega) (close g large B) test y j

end
end SphericalDesigns.Construction.Low
