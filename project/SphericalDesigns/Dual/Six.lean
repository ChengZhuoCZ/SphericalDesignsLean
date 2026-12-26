import SphericalDesigns.Dual.Orders

/-! Combine both poles against each real test and keep the
frame energy available for other errors of the same test. -/
namespace SphericalDesigns.Construction.Dual
open Real Finset Arc
open SphericalDesigns.Polar (OscRows)
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 28000

variable {L n : ℕ} {row : Fin 26} {X Y : ℕ → ℝ}

def Six := ∀ d, Qualified (witness d) d
def primary (n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (big : 1000 ≤ L) (y : OscRows (L-1)) :=
  ∑ d, (north n row X Y big y d - south n row X Y big y d)

theorem all_six (cert : Matrices) (q : Six) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (y : OscRows (L-1)) :
    |primary n row X Y big y| ≤ 49/1000 * √(total L n row X Y y) + 1/10^12 * ‖y‖ := by
  have w := two_poles (fun d => remainder L n row X Y y (pick big d))
    (fun d => remainder_nonneg cert g hi big u y _) (total_bound cert g hi big u y)
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum
    (fun d _ => (abs_sub ..).trans (one_order (q d) g hi big u y))).trans ?_)
  rw [sum_add_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  push_cast
  exact add_le_add w (by linarith only [norm_nonneg y])

theorem with_errors (cert : Matrices) (q : Six) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (y : OscRows (L-1)) {z r : ℝ}
    (aliases : |z-primary n row X Y big y| ≤ 12/10000 * ‖y‖)
    (motion : |r| ≤ √3/8*(85/1000)^2 * ‖y‖) :
    |z+r| ≤ 84/1000 * √(Counts.samples L n row X Y y) := by
  have a : 0 ≤ total L n row X Y y := sub_nonneg.mpr (uniform_frame cert g hi big u y)
  have b := combined_radius a (norm_nonneg y)
    (show 17/10000*‖y‖^2 + total L n row X Y y ≤ Counts.samples L n row X Y y
      by rw [total,add_sub_cancel])
  have tr (x y : ℝ) : |x| ≤ |x-y|+|y| := by
    simpa only [sub_add_cancel] using abs_add_le (x-y) y
  have h := (tr ..).trans (add_le_add aliases (all_six cert q g hi big u y))
  exact (abs_add_le ..).trans ((add_le_add h motion).trans (by linarith only [b]))

end
end SphericalDesigns.Construction.Dual

