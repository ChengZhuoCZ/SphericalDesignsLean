import SphericalDesigns.Arc.HalfWidth
import SphericalDesigns.Arc.Physical

/-! Half-space corrections for the unique possible unequal split. -/
namespace SphericalDesigns.Construction.Arc
open Real SphericalDesigns.Mask.Tail Low
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 8192

variable {L n d m : ℕ} {i : Fin 26} {x y z s u w f : ℝ} {X Y : ℕ → ℝ}

lemma factor_bounds (h : 680 < (m:ℝ)) :
    1 ≤ Counts.factor m ∧ Counts.factor m ≤ 1002/1000 := by
  refine ⟨Counts.factor_lower (by linarith only [h]),sqrt_le_iff.mpr ⟨by norm_num,?_⟩⟩
  apply (div_le_iff₀ (by linarith only [h] : 0 < (m:ℝ)-1)).mpr
  linarith only [h]

lemma Shifted.uneven (z : ℝ) (sp : 0 ≤ s) (l : 1 ≤ f) (r : f ≤ 1002/1000) :
    Shifted 40 z (z+(s*f-s/f)/2) s ((s*f+s/f)/2) := by
  have fp : 0 < f := by linarith only [l]
  have lp := (sq_le_sq₀ zero_le_one fp.le).mpr l
  have rp := (sq_le_sq₀ fp.le (by norm_num)).mpr r
  have a : 0 ≤ (f-1/f)/2 := by
    rw [le_div_iff₀ (by norm_num : (0:ℝ)<2),zero_mul,sub_nonneg,div_le_iff₀ fp]
    nlinarith only [lp]
  have b : (f-1/f)/2 ≤ 2/1000 := by
    rw [div_le_iff₀ (by norm_num : (0:ℝ)<2),sub_le_iff_le_add',← sub_le_iff_le_add,le_div_iff₀ fp]
    nlinarith only [l,rp,mul_le_mul_of_nonneg_right r (sub_nonneg.mpr l)]
  have c : 1 ≤ (f+1/f)/2 := by
    rw [le_div_iff₀ (by norm_num : (0:ℝ)<2),←sub_le_iff_le_add',le_div_iff₀ fp]
    nlinarith only [sq_nonneg (f-1)]
  have t : (f+1/f)/2 ≤ 1000004/1000000 := by
    rw [div_le_iff₀ (by norm_num : (0:ℝ)<2),←le_sub_iff_add_le',div_le_iff₀ fp]
    have h := (sq_le_sq₀ (sub_nonneg.mpr l) (by norm_num : (0:ℝ) ≤ 2/1000)).mpr
      (by linarith only [r] : f-1 ≤ 2/1000)
    nlinarith only [h,l]
  simp only [one_div] at a b c t
  rw [show s/f = s*(1/f) by ring]
  constructor <;> norm_num [adj,stretch] <;>
    linarith only [mul_le_mul_of_nonneg_left a sp,mul_le_mul_of_nonneg_left b sp,
      mul_le_mul_of_nonneg_left c sp,mul_le_mul_of_nonneg_left t sp]

lemma relative_offset (g : Counts.Grid L n i) (h : d < n) (south : Bool) (x : ℝ) :
    relative L n south (centerAt L (2*n+1) (site n south d)+x) =
      c0 d + (β L n)⁻¹ * localX south x := by
  have a (y : ℝ) : turn L south (y+x) = turn L south y + localX south x := by
    cases south <;> simp [turn,localX] <;> ring
  rw [relative,a,turn_center h]
  have p := (beta g).1
  field_simp

lemma fits_of (g : Counts.Grid L n i) (h : d < 304) (v : Normalized d z s)
    (a : Shifted d z w s u)
    (e : (x = w+u ∧ y = w-u) ∨ (y = w+u ∧ x = w-u)) :
    Fits (box d) (c0 d + (β L n)⁻¹*x) (c0 d + (β L n)⁻¹*y) := by
  refine ⟨_,_,v.inside a g h,?_⟩
  rcases e with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · left;constructor <;> ring
  · right;constructor <;> ring

theorem station_box (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (h : d < 304) (south : Bool) (B : UniformCells i n X Y) :
    let j := site n south d
    Fits (box d)
      (relative L n south (Counts.ordinate L n i X Y true j))
      (relative L n south (Counts.ordinate L n i X Y false j)) := by
  have hn := size_n g big
  have dn : d < n := by omega
  intro j
  have v := uniform_offsets g hi big h south B
  simp only [Counts.ordinate,if_true,Bool.false_eq_true,if_false]
  rw [relative_offset g dn,relative_offset g dn]
  let m := Counts.mass L n i j
  let s := Counts.halfSpace (levelN n j) m (X j) (Y j)
  have sp : 0 ≤ s := sqrt_nonneg _
  by_cases e : Counts.uneven (levelN n j) m
  · obtain ⟨j0,k⟩ := g.uneven_location (site_lt dn south) e
    have f : south = false := by cases south <;> simp [site] at j0 ⊢;omega
    subst south
    have eq : d = 40 := j0
    subst d
    have p : 680 < (m:ℝ) := (g.at40 (B.inCells hi) (site_lt dn false) k).1
    obtain ⟨l,r⟩ := factor_bounds p
    refine fits_of g h v (Shifted.uneven _ sp l r) (.inr ⟨?_,?_⟩)
    all_goals dsimp only [m,j] at e
    all_goals
      dsimp only [s,m,j]
      simp only [s,m,j,Counts.plusOffset,Counts.minusOffset,if_pos e,localX,Bool.false_eq_true,if_false,
        Counts.z]

      ring
  · refine fits_of g h v (Shifted.regular _ _ sp) ?_
    all_goals dsimp only [m,j] at e
    cases south
    · left
      simp only [s,m,j,Counts.plusOffset,Counts.minusOffset,if_neg e,Counts.z,localX,
        Bool.false_eq_true,if_false,sub_eq_add_neg]
      exact ⟨True.intro,True.intro⟩
    · right
      simp only [s,m,j,Counts.plusOffset,Counts.minusOffset,if_neg e,Counts.z,localX,if_true,neg_div]

      constructor <;> ring

end
end SphericalDesigns.Construction.Arc

