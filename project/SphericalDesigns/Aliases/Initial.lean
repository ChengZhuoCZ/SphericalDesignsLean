import SphericalDesigns.Aliases.Ends

/-! The uniform initial bound in joint form with the motion error.
The ordinary gradient budget and the six reserves are used once. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset Arc Low SphericalDesigns.Polar SphericalDesigns.Mask.Tail
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 24576

variable {L n j : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma ends (hn : 528 ≤ n) (f : ℕ → ℝ) (u : ∀ j < n, 6 ≤ levelN n j → f j = 0) :
    ∑ j ∈ range n, f j = ∑ d : Fin 6, (f (site n false d) + f (site n true d)) := by
  let g := fun j => if j < 6 then f j else 0
  let h := fun j => if j < 6 then f (n-1-j) else 0
  have l : ∑ j ∈ range n, f j = ∑ j ∈ range n, (g j + h (n-1-j)) := by
    apply sum_congr rfl
    intro j hj
    have p := mem_range.mp hj
    dsimp only [g,h]
    rw [show n-1-(n-1-j)=j by omega]
    by_cases a : j < 6
    · rw [if_pos a,if_neg (by omega),add_zero]
    rw [if_neg a,zero_add]
    split
    · rfl
    · exact u _ p (by unfold levelN;omega)
  rw [l,sum_add_distrib,sum_range_reflect h,←sum_add_distrib]
  have e : ∑ j ∈ range 6, (g j+h j) = ∑ j ∈ range n, (g j+h j) := by
    apply sum_subset (range_mono (by omega))
    intro j _ hj
    simp only [mem_range] at hj
    simp [g,h,hj]
  rw [←e,←Fin.sum_univ_eq_sum_range]
  exact sum_congr rfl (fun d _ => by simp [g,h,d.isLt,site])

lemma pairing (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (y : OscRows (L-1)) (X Y : ℕ → ℝ) :
    ⟪y,main L n i X Y⟫ = Dual.primary n i X Y big y := by
  change ⟪y,∑ j ∈ range n, group L n i X Y j⟫ = _
  rw [inner_sum,ends (size_n g big) (fun j => ⟪y,group L n i X Y j⟫) ?_,Dual.primary]
  · apply sum_congr rfl
    intro d _
    rw [paired g hi big,paired g hi big]
    change 1 * Dual.north n i X Y big y d + -1 * Dual.south n i X Y big y d = _
    ring
  · intro j _ l
    simp only [group,mainAt,inactive _ _ _ _ _ (Or.inl l),add_zero,inner_zero_right]

theorem seed_error (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (u : UniformCells i n X Y) (y : OscRows (L-1)) :
    |⟪y,initial L n i X Y⟫ - Dual.primary n i X Y big y| ≤ 12/10000*‖y‖ := by
  rw [split_initial,inner_add_right,pairing g hi big,add_sub_cancel_left]
  exact (abs_real_inner_le_norm ..).trans (by
    rw [mul_comm];exact mul_le_mul_of_nonneg_right (all_other g hi big u) (norm_nonneg _))

theorem combined (cert : Matrices) (q : Dual.Six)
    (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L) (u : UniformCells i n X Y)
    (y r : OscRows (L-1)) (motion : ‖r‖ ≤ √3/8*(85/1000)^2) :
    |⟪y,initial L n i X Y+r⟫| ≤ 84/1000 * √(Counts.samples L n i X Y y) := by
  rw [inner_add_right]
  apply Dual.with_errors cert q g hi big u y (seed_error g hi big u y)
  exact (abs_real_inner_le_norm ..).trans (by
    rw [mul_comm];exact mul_le_mul_of_nonneg_right motion (norm_nonneg _))

end
end SphericalDesigns.Construction.Aliases

