import SphericalDesigns.Dual.Physical

/-! Keep a part of each signed score after paying for the ordinary
frame lower bound. This makes the two ends independent in the
subsequent Cauchy–Schwarz estimate. -/
namespace SphericalDesigns.Construction.Dual
open Real Finset Low Bessel Arc SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 28000

variable {L n k : ℕ} {row : Fin 26} {d : Fin 6} {D : Triangle.Columns}
  {v : Fin (k+1) → ℝ} {s : Bool} {A X Y : ℕ → ℝ}

def mass (L : ℕ) (v : Fin (k+1) → ℝ) := (L:ℝ)^2 * (2*∑ j, (v j)^2)
def surplus (L n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (d : Fin 6) (v : Fin (k+1) → ℝ) :=
  score L n row (Counts.ordinate L n row X Y true) (Counts.ordinate L n row X Y false)
    (slot d) v - 17/10000 * mass L v

lemma mass_nonneg (L : ℕ) (v : Fin (k+1) → ℝ) : 0 ≤ mass L v :=
  mul_nonneg (sq_nonneg _) (mul_nonneg (by norm_num) (sum_nonneg fun _ _ => sq_nonneg _))

theorem Qualified.spare (z : Qualified D d) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (top : slot d+1+k < L)
    (v : Fin (k+1) → ℝ) (s : Bool) :
    ∃ A, Spectrum (slot d) L n v s A ∧
      saved D d (vector L n A) ≤ surplus L n row X Y d v := by
  choose F h using exists_spectrum g top v
  let R := fun e => saved D d (vector L n (F e))
  let N := fun e => size L n (F e)
  have b : ArcTest L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) (slot d) v R N := by
    refine ⟨fun e => (sub_le_sub_left (cost_le g _ _ _) _).trans
      (z.comparison g hi big u top (h e)),?_⟩
    dsimp only [N]
    linarith only [(h false).size_bound g top,(h true).size_bound g top]
  have w := to_square_sum g big (close g big (u.inCells hi) _)
    (by have := small_slot d;omega) top v b
  refine ⟨F s,h s,?_⟩
  have a : R s ≤ R false + R true := by
    cases s
    · exact le_add_of_nonneg_right (saved_pos ..)
    · exact le_add_of_nonneg_left (saved_pos ..)
  exact a.trans (le_sub_iff_add_le'.mpr w)

theorem at_end (z : Qualified D d) (c : Solution D d)
    (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (top : slot d+1+k < L)
    (v : Fin (k+1) → ℝ) (s : Bool) :
    0 ≤ surplus L n row X Y d v ∧
      |ring L n row X Y d v s| ≤
        (Transition.dualLimits d:ℝ) * √(surplus L n row X Y d v) + 8/10^15*√(mass L v) := by
  obtain ⟨A,h,f⟩ := z.spare g hi big u top v s
  refine ⟨(saved_pos ..).trans f,(c.ring_bound g hi big u h).trans ?_⟩
  have m : √(size L n A) ≤ 2*√(mass L v) := by
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [sq_sqrt (size_pos g _),mul_pow,sq_sqrt (mass_nonneg ..)]
    norm_num only
    exact energy_control g top h
  exact add_le_add (mul_le_mul_of_nonneg_left (sqrt_le_sqrt f) (limit_pos d))
    (by linarith only [m])

theorem two_components (z : Qualified D d) (c : Solution D d) (g : Counts.Grid L n row)
    (hi : row.val < 25) (big : 1000 ≤ L) (u : UniformCells row n X Y)
    (top : slot d+1+k < L) (v w : Fin (k+1) → ℝ) :
    let a := surplus L n row X Y d v + surplus L n row X Y d w
    let b := mass L v + mass L w
    |ring L n row X Y d v false| + |ring L n row X Y d w true| ≤
      (Transition.dualLimits d:ℝ) * (√2 * √a) + 16/10^15*√b := by
  intro a b
  obtain ⟨p,x⟩ := at_end z c g hi big u top v false
  obtain ⟨q,y⟩ := at_end z c g hi big u top w true
  have m := mul_le_mul_of_nonneg_left (sum_root p q (le_refl a)) (limit_pos d)
  have h : √(mass L v) ≤ √b := sqrt_le_sqrt (le_add_of_nonneg_right (mass_nonneg ..))
  have k : √(mass L w) ≤ √b := sqrt_le_sqrt (le_add_of_nonneg_left (mass_nonneg ..))
  linarith only [x,y,m,h,k]

end
end SphericalDesigns.Construction.Dual

