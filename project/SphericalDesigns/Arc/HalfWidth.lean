import SphericalDesigns.Arc.Reduction
import SphericalDesigns.Arc.Rescale

/-! Convert the integer tests on the table of polar cells into bounds
for the actual displacements used in Counts.ordinate. -/
namespace SphericalDesigns.Construction.Arc
open Real SphericalDesigns.Mask.Tail
open Transition.Geom (Raw)
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

variable {L n d : ℕ} {i : Fin 26} {x y : ℝ} {b : Raw} {X Y : ℕ → ℝ}

lemma vert_bounds {M : ℕ} (p : 0 < (M:ℝ)) (rep : b.represented (M*x) (M*y))
    (ok : vertTest (limits d) b M) :
    (sMin d:ℝ) ≤ sqrt (1/4+2*y-x^2) ∧ sqrt (1/4+2*y-x^2) ≤ (sMax d:ℝ) := by
  obtain ⟨a,u⟩ := ok
  have l := (Int.cast_le (R:=ℝ)).mpr a
  have r := (Int.cast_le (R:=ℝ)).mpr u
  push_cast at l r
  obtain ⟨f,g⟩ := range_sq rep
  have v := mul_le_mul_of_nonneg_left rep.2.2.1 p.le
  have w := mul_le_mul_of_nonneg_left rep.2.2.2 p.le
  unfold sMin sMax;push_cast
  constructor
  · apply le_sqrt_of_sq_le
    apply le_of_mul_le_mul_left _ (sq_pos_of_pos p)
    linarith only [g,v,l]
  · apply sqrt_le_iff.mpr
    refine ⟨div_nonneg (Nat.cast_nonneg _) (by norm_num),?_⟩
    apply le_of_mul_le_mul_left _ (sq_pos_of_pos p)
    linarith only [f,w,r]

lemma normalized {M : ℕ} (hi : i.val < 25) (h : d < 304) (sm : M = denom i d)
    (rep : (sourceBox i d).represented (M*x) (M*y)) :
    Normalized d x (if d = 0 then 0 else sqrt (1/4+2*y-x^2)) := by
  subst M
  obtain ⟨_,a,c,f,v⟩ := every_raw h hi
  have l := (Int.cast_le (R:=ℝ)).mpr a
  have r := (Int.cast_le (R:=ℝ)).mpr c
  push_cast at l r
  have p := denom_pos hi h
  have low : (zMin d:ℝ) ≤ x := by
    unfold zMin;push_cast
    apply le_of_mul_le_mul_left _ p
    linarith only [l,rep.1]
  have high : x ≤ (zMax d:ℝ) := by
    unfold zMax;push_cast
    apply le_of_mul_le_mul_left _ p
    linarith only [r,rep.2.1]
  split
  · next eq =>
    refine ⟨low,high,?_,?_⟩
    · simp [sMin,f eq]
    · unfold sMax;push_cast;exact div_nonneg (Nat.cast_nonneg _) (by norm_num)
  · next ne =>
    obtain ⟨a,t⟩ := vert_bounds p rep (v ne)
    exact ⟨low,high,a,t⟩

lemma local_sq (south : Bool) (x m : ℝ) : (localX south x / m)^2 = (x/m)^2 := by
  cases south <;> simp [localX,neg_div]

lemma half_eq (hn : 528 ≤ n) (hd : d < 304) (south : Bool) (M : ℕ) (x y : ℝ) :
    Counts.halfSpace (levelN n (site n south d)) M x y =
    if d = 0 then 0 else sqrt (1/4+2*(y/M)-(localX south x/M)^2) := by
  rw [site_level (by omega),local_sq]
  by_cases h : d = 0
  · rw [if_pos h,h,show levelN n 0 = 0 by unfold levelN;omega, Counts.half_zero]
  · have ne : levelN n d ≠ 0 := by unfold levelN;omega
    rw [if_neg h,Counts.halfSpace,Counts.varianceInput,if_neg ne,Counts.z]

theorem uniform_offsets (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (h : d < 304) (south : Bool) (B : UniformCells i n X Y) :
    let j := site n south d
    let m := Counts.mass L n i j
    Normalized d (localX south (X j)/m) (Counts.halfSpace (levelN n j) m (X j) (Y j)) := by
  dsimp only
  rw [half_eq (Low.size_n g big) h]
  exact normalized hi h rfl (reduced g hi big h south (B.local_box hi (Low.size_n g big) h south))

end
end SphericalDesigns.Construction.Arc

