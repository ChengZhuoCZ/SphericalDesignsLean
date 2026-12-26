import SphericalDesigns.Counts.Windows

/-! The actual ordinates of the two polygons. A group with only one
polygon uses an empty second polygon at the very same ordinate. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Transition.Geom Transition.Geom.Tables
noncomputable section
set_option maxHeartbeats 900000

def z (m : ℕ) (X : ℝ) : ℝ := X/m

def varianceInput (d m : ℕ) (X Y : ℝ) : ℝ :=
  if d = 0 then ((z m X)^2-1/4)/2 else Y/m

def halfSpace (d m : ℕ) (X Y : ℝ) : ℝ :=
  sqrt (1/4+2*varianceInput d m X Y - (z m X)^2)

def factor (m : ℕ) : ℝ := sqrt (((m:ℝ)+1)/((m:ℝ)-1))

def uneven (d m : ℕ) : Prop := d ≠ 0 ∧ m % 2 = 1

instance (d m : ℕ) : Decidable (uneven d m) := by unfold uneven; infer_instance

def plusOffset (d m : ℕ) (X Y : ℝ) : ℝ :=
  z m X + if uneven d m then -(halfSpace d m X Y / factor m) else halfSpace d m X Y

def minusOffset (d m : ℕ) (X Y : ℝ) : ℝ :=
  z m X + if uneven d m then factor m * halfSpace d m X Y else -halfSpace d m X Y

def ordinate (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (first : Bool) (j : ℕ) : ℝ :=
  centerAt L (2*n+1) j +
    (if first then plusOffset else minusOffset) (levelN n j) (mass L n i j) (X j) (Y j)

variable {n j L : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma half_zero (m : ℕ) (x y : ℝ) : halfSpace 0 m x y = 0 := by
  unfold halfSpace varianceInput
  rw [if_pos rfl,show (1/4:ℝ)+2*(((z m x)^2-1/4)/2)-(z m x)^2 = 0 by ring,sqrt_zero]

lemma factor_lower {m : ℕ} (h : 1 < (m:ℝ)) : 1 ≤ factor m := by
  apply Real.le_sqrt_of_sq_le
  exact (le_div_iff₀ (by linarith : 0 < (m:ℝ)-1)).mpr (by linarith)

lemma Grid.uneven_location (g : Grid L n i) (jn : j < n)
    (e : uneven (levelN n j) (mass L n i j)) : j = 40 ∧ levelN n j = 40 := by
  obtain ⟨ne,odd⟩ := e
  have l := g.length
  have k := g.mass_cast jn
  have h := (g.delta_info jn).2.2 ne
  unfold levelN
  by_cases f : j = 40
  · omega
  · have := h f
    omega

lemma clipped_zero : (clipped n j).val = 0 ↔ levelN n j = 0 := by
  dsimp [clipped]; omega

lemma threshold_le (d : ℕ) : (Raw.threshold d:ℝ) ≤ 9/10 := by
  unfold Raw.threshold
  split_ifs <;> norm_num

lemma Grid.centered_bounds (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) :
    let m := mass L n i j
    let d := levelN n j
    let s := halfSpace d m (X j) (Y j)
    |z m (X j)| + s ≤ (Raw.threshold (clipped n j).val:ℝ) ∧
      s^2 = 1/4 + 2*varianceInput d m (X j) (Y j) - (z m (X j))^2 := by
  obtain ⟨low,eq⟩ := g.min_mass jn
  have cert := all_grid i (clipped n j)
  by_cases endp : levelN n j = 0
  · have zero := clipped_zero.mpr endp
    have b := (Raw.normalize _ cert (B j jn) low eq).1
    rw [orient_ratio] at b
    have zt := (Rat.cast_lt (K:=ℝ)).mpr cert.2.2.2.2.1
    dsimp only
    rw [endp,half_zero,add_zero]
    refine ⟨b.trans zt.le,?_⟩
    rw [varianceInput,if_pos rfl]
    ring
  have pos : 0 < (clipped n j).val := Nat.pos_of_ne_zero (mt clipped_zero.mp endp)
  obtain ⟨lo,_,ab⟩ := Raw.physical _ cert pos (B j jn) low eq
  simp only [orient_sq,orient_ratio] at lo ab
  simp only [halfSpace,varianceInput,if_neg endp,z]
  exact ⟨ab.le,Real.sq_sqrt (le_trans (by norm_num) lo.le)⟩

lemma Grid.at40 (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (d : levelN n j = 40) :
    let m := mass L n i j
    let s := halfSpace (levelN n j) m (X j) (Y j)
    680 < (m:ℝ) ∧ 2/5 < s ∧ |z m (X j)|+factor m*s < 62/100 := by
  have lev : (clipped n j).val = 40 := by simp [clipped,d]
  simp only [halfSpace,varianceInput,if_neg (show levelN n j ≠ 0 by omega)]
  simpa only [orient_sq,orient_ratio] using spread_at40 lev (B j jn) (g.min_mass jn).1

lemma Grid.offsets (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) :
    let m := mass L n i j
    let d := levelN n j
    |plusOffset d m (X j) (Y j)| ≤ 9/10 ∧ |minusOffset d m (X j) (Y j)| ≤ 9/10 := by
  intro m d
  let s := halfSpace d m (X j) (Y j)
  have sp : 0 ≤ s := Real.sqrt_nonneg _
  unfold plusOffset minusOffset
  refine ⟨(abs_add_le ..).trans ?_,(abs_add_le ..).trans ?_⟩
  all_goals
    by_cases e : uneven d m
    · obtain ⟨lo,_,ub⟩ := g.at40 B jn (g.uneven_location jn e).2
      have f := factor_lower (m:=m) (by change 680 < (m:ℝ) at lo; linarith)
      have fp : 0 < factor m := by linarith
      have span : |z m (X j)| + factor m*s ≤ 9/10 := ub.le.trans (by norm_num)
      rw [if_pos e]
      apply le_trans _ span
      apply add_le_add (le_refl _)
      first
      | rw [abs_neg,abs_of_nonneg (div_nonneg sp fp.le)]
        exact (div_le_self sp f).trans (le_mul_of_one_le_left sp f)
      | exact (abs_of_nonneg (mul_nonneg fp.le sp)).le
    · have span := (g.centered_bounds B jn).1.trans (threshold_le _)
      rw [if_neg e]
      first | rw [abs_of_nonneg sp] | rw [abs_neg,abs_of_nonneg sp]
      exact span

theorem Grid.far (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (lev : 45 ≤ levelN n j) :
    let m := mass L n i j
    |z m (X j)| ≤ Z ∧ |halfSpace (levelN n j) m (X j) (Y j)-1/2| ≤ S := by
  have lev' : 45 ≤ (clipped n j).val := by dsimp [clipped]; omega
  simp only [halfSpace,varianceInput,if_neg (show levelN n j ≠ 0 by omega)]
  simpa only [orient_sq,orient_ratio] using far_window lev' (B j jn) (g.min_mass jn).1

theorem Grid.sites (g : Grid L n i) (B : InCells i n X Y) :
    SiteBounds L n (ordinate L n i X Y true) (ordinate L n i X Y false) := by
  constructor
  · intro j jn
    simp only [ordinate,if_true,if_false,Bool.false_eq_true,add_sub_cancel_left]
    exact g.offsets B jn
  all_goals
    intro j jn lev
    have eq : ¬uneven (levelN n j) (mass L n i j) := by
      intro e
      have := (g.uneven_location jn e).2
      omega
    obtain ⟨x,s⟩ := g.far B jn lev
    simp only [ordinate,if_true,if_false,Bool.false_eq_true,plusOffset,minusOffset,if_neg eq]
  · convert x using 2; ring
  · convert s using 2; ring

end
end SphericalDesigns.Construction.Counts
