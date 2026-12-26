import SphericalDesigns.Counts.Population
import SphericalDesigns.AllTransitionMonomials
import SphericalDesigns.TransitionSpreads

/-! Geometric box bounds apply also when the length of the array of rings
is unbounded. All groups beyond level 125 use the cell of that level. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Mask.Coefficients SphericalDesigns.Wind
open Transition.Geom Transition.Geom.Tables
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 32768

def clipped (n j : ℕ) : Fin 126 := ⟨min 125 (levelN n j),by omega⟩

def cell (i : Fin 26) (n j : ℕ) := atRing (grid i) (clipped n j)

/-- The tables use pole-facing coordinates. The variable X in
`ordinate` is a displacement in increasing global colatitude. -/
def orientedX (n j : ℕ) (x : ℝ) := if 2*j < n then x else -x

lemma orient_twice (n j : ℕ) (x : ℝ) : orientedX n j (orientedX n j x) = x := by
  unfold orientedX
  split <;> simp

lemma orient_abs (n j : ℕ) (x : ℝ) : |orientedX n j x| = |x| := by
  unfold orientedX
  split <;> simp

lemma orient_ratio (n j : ℕ) (x y : ℝ) : |orientedX n j x/y| = |x/y| := by
  rw [abs_div,orient_abs,abs_div]

lemma orient_sq (n j : ℕ) (x y : ℝ) : (orientedX n j x/y)^2 = (x/y)^2 := by
  rw [←sq_abs,orient_ratio,sq_abs]

def InCells (i : Fin 26) (n : ℕ) (X Y : ℕ → ℝ) : Prop :=
  ∀ j < n, (cell i n j).represented (orientedX n j (X j)) (Y j)

variable {L n j : ℕ} {i : Fin 26}

lemma Grid.equator (g : Grid L n i) :
    let d := levelN n j
    mesh L (2*n+1)*(Transition.Geom.site d : ℝ)/L ≤ π/2 := by
  have large := g.large
  let d := levelN n j
  have hn := g.length
  have h : 2*d + 1 ≤ n := by unfold d levelN; omega
  have hr : 2*(d:ℝ)+1 ≤ n := by exact_mod_cast h
  have sp : 0 < step n := by unfold step; positivity
  have eq : (Transition.Geom.site d:ℝ) = (d:ℝ)+3/4 := by unfold Transition.Geom.site; push_cast; rfl
  change mesh L (2*n+1)*(Transition.Geom.site d:ℝ)/L ≤ _
  rw [eq,← center_eq,center_angle (by omega)]
  linarith only [step_identity n,mul_le_mul_of_nonneg_right hr sp.le]

lemma Grid.clipped_lower (g : Grid L n i) (jn : j < n) (cap : 21 ≤ (clipped n j).val) :
    (integerLow (clipped n j).val:ℝ) ≤ (mass L n i j:ℝ) := by
  let d := (clipped n j).val
  let H := mesh L (2*n+1)
  let D := levelN n j
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  have lp : 0 < (L:ℝ) := by linarith
  have hp : 0 < H := g.mesh_product.1
  have low : (minH:ℝ) ≤ H := by
    simp only [minH,Rat.cast_div,Rat.cast_ofNat]
    exact g.spacing.1
  have up : H ≤ (maxH:ℝ) := by
    simp only [maxH,Rat.cast_div,Rat.cast_ofNat]
    exact g.spacing.2
  apply lower_mass d (by unfold d clipped; dsimp; omega) low up l
  have e : 21 ≤ D := le_trans cap (min_le_right ..)
  have err : nominalMass L n j - (adjust d:ℝ) ≤ (mass L n i j:ℝ) := by
    rw [g.mass_real jn]
    unfold adjust
    split
    · push_cast
      linarith only [(abs_le.mp (g.delta_error e)).1]
    · next h =>
      have lt : 21 < levelN n j := by dsimp [d,clipped] at h; unfold D at e; omega
      push_cast
      linarith only [(abs_le.mp (inner_error (L:=L) (i:=i) lt)).1]
  refine le_trans (sub_le_sub ?_ le_rfl) err
  have sp : 0 ≤ (Transition.Geom.site d:ℝ) := by unfold Transition.Geom.site; push_cast; positivity
  have mono : (Transition.Geom.site d:ℝ) ≤ (Transition.Geom.site D:ℝ) := by
    have dd : d ≤ D := min_le_right ..
    unfold Transition.Geom.site
    push_cast
    gcongr
  have sinmono : sin (H*(Transition.Geom.site d:ℝ)/L) ≤ sin (H*(Transition.Geom.site D:ℝ)/L) :=
    sin_le_sin_of_le_of_le_pi_div_two
      (by have : 0 ≤ H*(Transition.Geom.site d:ℝ)/L := by positivity
          linarith only [this,pi_pos]) (g.equator (j:=j)) (by gcongr)
  have hp' : 0 ≤ sin (H/(4*L)) :=
    sin_nonneg_of_nonneg_of_le_pi (by positivity) ((div_le_iff₀ (by positivity)).mpr (by
      norm_num [maxH] at up
      nlinarith only [l,up,mul_le_mul_of_nonneg_right pi_gt_three.le lp.le]))
  have trueval : nominalMass L n j = 2*(L:ℝ)^2*sin (H/(4*L))*sin (H*(Transition.Geom.site D:ℝ)/L) := by
    rw [nominalMass,level_weight (by exact_mod_cast lp : 0 < L) jn,centerWeight,wScale,center_eq]
    unfold D H Transition.Geom.site
    push_cast
    ring
  rw [trueval]
  exact mul_le_mul_of_nonneg_left sinmono (by positivity)

lemma fixed_eq : ∀ i : Fin 26, ∀ d : Fin 126, d.val < 21 →
    (fixed i d.val:ℤ) = mass0 i d := by decide +kernel

lemma Grid.min_mass (g : Grid L n i) (jn : j < n) :
    (mass0 i (clipped n j):ℝ) ≤ (mass L n i j:ℝ) ∧
      ((clipped n j).val < 21 → (mass L n i j:ℝ) = (mass0 i (clipped n j):ℝ)) := by
  by_cases cap : (clipped n j).val < 21
  · have lt : levelN n j < 21 := by dsimp [clipped] at cap; omega
    have eq : (clipped n j).val = levelN n j := min_eq_right (by omega)
    rw [← fixed_eq i _ cap,eq,g.mass_fixed jn lt,Int.cast_natCast]
    exact ⟨le_rfl,fun _ => rfl⟩
  · exact ⟨by rw [mass0,if_neg cap]; exact g.clipped_lower jn (le_of_not_gt cap),fun h => (cap h).elim⟩

end
end SphericalDesigns.Construction.Counts
