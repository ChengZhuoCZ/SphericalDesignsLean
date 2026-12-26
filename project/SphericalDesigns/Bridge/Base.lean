import SphericalDesigns.Motion.Powers
import SphericalDesigns.LatitudePhysicalTail
import SphericalDesigns.Box954.PhysicalParity

/-! Power coefficients of the physical groups in global colatitude,
with the single endpoint and odd split treated at their actual masses. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts SphericalDesigns.Polar SphericalDesigns.Mask.Tail Latitude
open Latitude.PhysicalMass954.BoxCert (moment_flip origin_flip)
open Transition.Geom Transition.Geom.Tables
noncomputable section
set_option maxHeartbeats 1600000
variable {L n j b : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : Motion.space L n i}

def ordinary (d m : ℕ) (x y : ℝ) (b : ℕ) :=
  (m:ℝ)*(rawMoment b (z m x) (halfSpace d m x y) - originLinear b (z m x) (varianceInput d m x y))

def extra (d m : ℕ) (x y : ℝ) (b : ℕ) :=
  if uneven d m then oddDiff b m (z m x) (halfSpace d m x y) (factor m)/b.factorial else 0

def base (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j b : ℕ) :=
  ordinary (levelN n j) (mass L n i j) (X j) (Y j) b +
  extra (levelN n j) (mass L n i j) (X j) (Y j) b

def source (X Y : ℕ → ℝ) (w : Motion.space L n i) (j : Fin n) (b : ℕ) :=
  base L n i X Y j b + Motion.variation X Y w j b

lemma var_flip (d m : ℕ) (x y : ℝ) :
    varianceInput d m (-x) y = varianceInput d m x y := by
  simp only [varianceInput,z,neg_div,neg_sq]

lemma half_flip (d m : ℕ) (x y : ℝ) : halfSpace d m (-x) y = halfSpace d m x y := by
  simp only [halfSpace,var_flip,z,neg_div,neg_sq]

lemma ordinary_flip (d m : ℕ) (x y : ℝ) (b : ℕ) :
    ordinary d m (-x) y b = (-1:ℝ)^b * ordinary d m x y b := by
  rw [ordinary,ordinary,half_flip,var_flip,show z m (-x) = -(z m x) by simp only [z,neg_div],
    moment_flip,origin_flip]
  ring

lemma orientation (d m : ℕ) (x y : ℝ) (n j b : ℕ) :
    |ordinary d m (orientedX n j x) y b| = |ordinary d m x y b| := by
  unfold orientedX
  split
  · rfl
  · rw [ordinary_flip,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]

lemma ordinary_bound (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (hb : 2 ≤ b) :
    |ordinary (levelN n j) (mass L n i j) (X j) (Y j) b| ≤ 2500*(9/10:ℝ)^b/b.factorial := by
  let d := levelN n j
  let m := mass L n i j
  let x := orientedX n j (X j)
  have v : varianceInput d m x (Y j) =
      if (clipped n j).val = 0 then ((x/m)^2-1/4)/2 else Y j/m := by
    simp only [clipped_zero];rfl
  have hs : halfSpace d m x (Y j)^2 = 1/4 + 2*varianceInput d m x (Y j) - (z m x)^2 := by
    dsimp only [x]
    unfold orientedX
    split
    · exact (g.centered_bounds B jn).2
    · rw [half_flip,var_flip,show z m (-X j) = -z m (X j) by simp only [z,neg_div],neg_sq]
      exact (g.centered_bounds B jn).2
  rw [←orientation _ _ _ _ n j b,ordinary,abs_mul,abs_of_nonneg (Nat.cast_nonneg _),v]
  rw [v] at hs
  exact Latitude.physical_cell_all _ (all_grid i (clipped n j))
    (all_monomials i (clipped n j)) (mass0_cap ..) (B j jn)
    (g.min_mass jn).1 (g.min_mass jn).2 hs b hb

lemma extra_bound (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (b : ℕ) :
    |extra (levelN n j) (mass L n i j) (X j) (Y j) b| ≤ 20*(9/10:ℝ)^b/b.factorial := by
  unfold extra
  split
  · next h =>
    obtain ⟨a,c,e⟩ := g.at40 B jn (g.uneven_location jn h).2
    rw [abs_div,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) b.factorial)]
    exact odd_cell_all a (by linarith only [c]) e.le b
  · rw [abs_zero];positivity

lemma extra_small (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (hb : b ≤ 100) :
    |extra (levelN n j) (mass L n i j) (X j) (Y j) b| ≤
      if levelN n j = 40 then ((b:ℝ)+2)*(62/100:ℝ)^b/b.factorial else 0 := by
  unfold extra
  split
  · next h =>
    have e := (g.uneven_location jn h).2
    obtain ⟨a,c,q⟩ := g.at40 B jn e
    rw [if_pos e,abs_div,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) b.factorial)]
    exact odd_cell_small a (by linarith only [c]) q.le b hb
  · rw [abs_zero];split <;> positivity

theorem high (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000)
    (j : Fin n) (hb : 16 ≤ b) :
    ‖(source X Y w j b : ℂ)‖ ≤ (Beta.Bhat b:ℝ)/b.factorial :=
  Kernel.assemble_source b _ _ _ (ordinary_bound g B j.isLt (by omega))
    (extra_bound g B j.isLt _) (Motion.variation_tail g B hw j (by omega))

end
end SphericalDesigns.Construction.Bridge

