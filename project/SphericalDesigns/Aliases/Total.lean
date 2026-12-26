import SphericalDesigns.Aliases.Interior

/-! The sum of all unreserved harmonics on the actual grid. Each
group is charged to its nearer end, and at most twice to that level. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset Arc SphericalDesigns.Mask.Tail SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (sparseSource packRates)
noncomputable section
set_option maxHeartbeats 1700000

def errorAt (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j : ℕ) (e : Bool) :=
  residual (L-1) (levelN n j) (count L n i j e) (θ L n i X Y j e) (shift n j e)

def other (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) :=
  ∑ j ∈ range n, (errorAt L n i X Y j true + errorAt L n i X Y j false)

variable {L n j : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma empty (t d : ℕ) (a b : ℝ) : residual t d 0 a b = 0 := by
  ext h
  simp [residual,packRates,tail,sparseSource,apply_ite]

theorem errorAt_le (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (u : UniformCells i n X Y) (jn : j < n) (e : Bool) :
    ‖errorAt L n i X Y j e‖ ≤ fee (levelN n j) := by
  by_cases h : count L n i j e = 0
  · rw [errorAt,h,empty,norm_zero]
    exact fee_nonneg _
  obtain ⟨a,b⟩ := envelope g hi big u jn e h
  exact allowance _ a (by rwa [Nat.sub_add_cancel (by omega : 1 ≤ L)])

theorem all_other (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (u : UniformCells i n X Y) :
    ‖other L n i X Y‖ ≤ 12/10000 := by
  refine (norm_sum_le ..).trans ((sum_le_sum (g:=fun j => 2*(fee j + fee (n-1-j))) ?_).trans ?_)
  · intro j hj
    have v := errorAt_le g hi big u (mem_range.mp hj)
    refine (norm_add_le ..).trans ((add_le_add (v true) (v false)).trans ?_)
    unfold levelN
    rcases le_total j (n-1-j) with l|l
    · rw [min_eq_left l];linarith only [fee_nonneg (n-1-j)]
    · rw [min_eq_right l];linarith only [fee_nonneg j]
  · rw [←mul_sum,sum_add_distrib,sum_range_reflect]
    linarith only [fee_sum n]

end
end SphericalDesigns.Construction.Aliases

