import SphericalDesigns.Counts.Cloud
import SphericalDesigns.Longitude.Form

/-! Unconditional high-frequency estimate over all boxes. The full
estimate for arbitrary tests records exactly the remaining low orders. -/
namespace SphericalDesigns.Construction
open Finset SphericalDesigns.Mask.Tail SphericalDesigns.Polar Staggered
noncomputable section
set_option maxHeartbeats 1100000

namespace Orders

def HighOnly {t : ℕ} (y : OscRows t) : Prop :=
  ∀ m : Fin t, order m < 310 → ∀ k, test y (degree m k) = 0

variable {t L n : ℕ} {a b σ s v : ℕ → ℝ} {q p : ℕ → ℕ}

lemma scores_zero (L n : ℕ) (q p : ℕ → ℕ) (a b : ℕ → ℝ)
    (y : OscRows t) (m : Fin t) (zero : ∀ k, test y (degree m k) = 0) :
    scores L n q p a b y m = 0 := by
  simp [scores,priced,north,nativeV,nativeH,weightedWave,coeff,zero,signedRow,solo,siteNorm,
    pairScore]

theorem FrameGrid.high_only (g : FrameGrid L n q p a b) (lt : t < L) (y : OscRows t)
    (hs : ∀ j < n, |σ j| = 1)
    (ok : ∀ j < n, admissible (levelN n j) (q j) (p j) (s j) (v j))
    (high : HighOnly y) :
    191/10^5*‖y‖^2 ≤ form L n q p a b σ s v y := by
  have l := g.large
  refine le_trans ?_ (scores_lower (by omega) y a b hs ok)
  rw [← parts,mul_sum]
  apply sum_le_sum
  intro m _
  rcases lt_or_ge (order m) 310 with low|big
  · rw [scores_zero L n q p a b y m (high m low),part_formula]
    simp [high m low]
  · exact g.high lt y m big

end Orders

namespace Counts
open Orders Transition.Geom.Tables

variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

/-- The box is nonempty even without solving the latitude equations. -/
theorem cells_nonempty (i : Fin 26) (n : ℕ) : ∃ X Y, InCells i n X Y := by
  refine ⟨fun j => orientedX n j (((cell i n j).xl:ℝ)/10^6),fun j => ((cell i n j).yl:ℝ)/10^6,?_⟩
  intro j _
  rw [orient_twice]
  let r := cell i n j
  have cert := all_grid i (clipped n j)
  have x : (r.xl:ℝ) ≤ r.xu := by exact_mod_cast cert.2.1
  have y : (r.yl:ℝ) ≤ r.yu := by exact_mod_cast cert.2.2.1
  change (r.xl:ℝ) ≤ _ ∧ _ ≤ (r.xu:ℝ) ∧ (r.yl:ℝ) ≤ _ ∧ _ ≤ (r.yu:ℝ)
  dsimp only [r] at *
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [x,y]

theorem Grid.frame (g : Grid L n i) (B : InCells i n X Y) :
    FrameGrid L n (q L n i) (p L n i) (ordinate L n i X Y true) (ordinate L n i X Y false) :=
  ⟨g.large,g.ratios.1,g.ratios.2.1,g.ratios.2.2,g.spacing.1,g.counts,g.sites B⟩

def samples (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (y : OscRows (L-1)) : ℝ :=
  form L n (q L n i) (p L n i) (ordinate L n i X Y true) (ordinate L n i X Y false)
    (fun _ => 1) (phaseA n) (phaseB n) y

theorem Grid.high_only (g : Grid L n i) (B : InCells i n X Y) (y : OscRows (L-1))
    (high : HighOnly y) : 191/10^5 * ‖y‖^2 ≤ samples L n i X Y y := by
  have l := g.large
  exact (g.frame B).high_only (by omega) y (fun _ _ => abs_one) (fun _ h => g.phases h) high

theorem Grid.with_low_terms (g : Grid L n i) (B : InCells i n X Y) (y : OscRows (L-1)) :
    17/10000*‖y‖^2 + (∑ m ∈ lowSet (L-1), Orders.deficit L n (q L n i) (p L n i)
        (ordinate L n i X Y true) (ordinate L n i X Y false) y m)
      + 21/10^5*(∑ m ∈ univ \ lowSet (L-1), part y m) ≤ samples L n i X Y y := by
  have l := g.large
  exact (g.frame B).lower (by omega) y (fun _ _ => abs_one) (fun _ h => g.phases h)

/-- For every L in this range there is a specific integer rule, with a
nonempty real box on which separation and high-order coercivity hold
simultaneously. This conclusion makes no assertion of exact integration. -/
theorem high_cloud (L : ℕ) (hL : 950 ≤ L) :
    ∃ (n : ℕ) (i : Fin 26), Grid L n i ∧ Fintype.card (Vertex L n i) = L^2 ∧
      (∃ X Y, InCells i n X Y) ∧
      ∀ X Y, InCells i n X Y →
        (∀ u v : Vertex L n i, u ≠ v → 1/(2*(L:ℝ)) < dist (seed L n i X Y u) (seed L n i X Y v)) ∧
        (∀ y : OscRows (L-1), HighOnly y → 191/10^5 * ‖y‖^2 ≤ samples L n i X Y y) := by
  obtain ⟨n,i,g,_,_⟩ := has_grid L hL
  exact ⟨n,i,g,g.cardinality,cells_nonempty i n,fun _ _ B => ⟨g.separated B,g.high_only B⟩⟩

end Counts
end
end SphericalDesigns.Construction
