import SphericalDesigns.WindTail.NativeCapSum
import SphericalDesigns.Longitude.Loss

/-! High-order use of the rounding policy. No common displacement for the
two polygon sizes and no reflection of integer masses is used. -/
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 600000

def centerWeight (L n j : ℕ) : ℝ := wScale L (centerAt L (2*n+1) j)
def nominalMass (L n j : ℕ) : ℝ :=
  2*L * sin (mesh L (2*n+1)/(4*L)) * centerWeight L n j

/-- Only those population bounds used by the high-order argument. The
first and last 22 levels allow the full endpoint freedom of the manuscript. -/
structure RingCounts (L n : ℕ) (q p : ℕ → ℕ) : Prop where
  first : ∀ j < n, 13 ≤ q j
  second : ∀ j < n, p j = 0 ∨ 13 ≤ p j
  paired : ∀ j < n, levelN n j ≠ 0 → levelN n j ≠ 40 → p j = q j
  outer : ∀ j < n, q j + p j ≤ 400 ∨ ((q j + p j : ℕ):ℝ) ≤ nominalMass L n j + 11/2
  interior : ∀ j < n, 21 < levelN n j → |((q j + p j : ℕ):ℝ) - nominalMass L n j| ≤ 2

/-- A uniform sinc estimate with explicit slack in the endpoint. -/
lemma mass_sinc {L h : ℝ} (l : 950 ≤ L) (hl : 0 ≤ h) (hu : h ≤ 6) :
    (99999/100000)*(h/2) ≤ 2*L*sin (h/(4*L)) ∧ 2*L*sin (h/(4*L)) ≤ h/2 := by
  have lp : 0 < L := by linarith
  have a : 0 ≤ h/(4*L) := by positivity
  have b : h/(4*L) ≤ 1/500 := (div_le_iff₀ (by positivity)).mpr (by linarith)
  have e : 2*L*(h/(4*L)) = h/2 := by field_simp; ring
  have z : (99999/100000)*(h/(4*L)) ≤ sin (h/(4*L)) := by
    rcases eq_or_lt_of_le a with a0|a0
    · rw [← a0]; simp
    have x := sin_gt_sub_cube a0 (by linarith)
    have xx := (sq_le_sq₀ a (by norm_num : (0:ℝ) ≤ 1/500)).mpr b
    nlinarith only [x, a, mul_le_mul_of_nonneg_right xx a]
  exact ⟨by linarith only [mul_le_mul_of_nonneg_left z (by positivity : 0 ≤ 2*L), e],
    (mul_le_mul_of_nonneg_left (sin_le a) (by positivity : 0 ≤ 2*L)).trans_eq e⟩

/-- The mass comparison is valid already in the narrow cap m/w ≤ 1.2.
The stronger interior bound is used only where the two polygons are equal. -/
lemma paired_mass_ratio {L h w q : ℝ} (l : 950 ≤ L) (hl : 5929/1000 ≤ h) (hu : h ≤ 6)
    (big : 310/(6/5) ≤ w)
    (rounded : |(q+q) - 2*L*sin (h/(4*L))*w| ≤ 2) :
    1478/1000*w < q ∧ 997/1000*(h*w) ≤ 4*q ∧ 4*q ≤ 1003/1000*(h*w) := by
  have wp : 0 ≤ w := by linarith
  have hw := mul_le_mul_of_nonneg_right hl wp
  have s := mass_sinc l (by linarith : 0 ≤ h) hu
  have lo := mul_le_mul_of_nonneg_right s.1 wp
  have hi := mul_le_mul_of_nonneg_right s.2 wp
  obtain ⟨a,b⟩ := abs_le.mp rounded
  refine ⟨?_,?_,?_⟩ <;> linarith only [hw, lo, hi, a, b, big]

variable {L n j m : ℕ} {q p : ℕ → ℕ}

lemma large_center_level (l : 950 ≤ L) (hu : mesh L (2*n+1) ≤ 6)
    (jn : j < n) (big : 310/(6/5) ≤ centerWeight L n j) :
    40 < levelN n j := by
  have lp : 0 < (L:ℝ) := by exact_mod_cast (by omega : 0 < L)
  have u := (physical_centers (n:=n) lp j (by omega)).2.2 jn
  by_contra! le
  have b : (levelN n j : ℝ) ≤ 40 := by exact_mod_cast le
  have h := mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ (levelN n j:ℝ)+3/4)
  unfold centerWeight at big
  linarith only [b, h, u, big]

theorem RingCounts.large_center (C : RingCounts L n q p) (l : 950 ≤ L)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (hu : mesh L (2*n+1) ≤ 6)
    (jn : j < n) (big : 310/(6/5) ≤ centerWeight L n j) :
    let w := centerWeight L n j
    let h := mesh L (2*n+1)
    40 < levelN n j ∧ p j = q j ∧ 1478/1000*w < q j ∧
      997/1000*(h*w) ≤ 4*q j ∧ 4*(q j:ℝ) ≤ 1003/1000*(h*w) := by
  have lev := large_center_level l hu jn big
  have pair := C.paired j jn (by omega) (by omega)
  have rd := C.interior j jn (by omega)
  rw [pair, Nat.cast_add] at rd
  exact ⟨lev,pair,paired_mass_ratio (by exact_mod_cast l) hl hu big rd⟩

theorem RingCounts.narrow_cap (C : RingCounts L n q p) (l : 950 ≤ L)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (hu : mesh L (2*n+1) ≤ 6)
    (jn : j < n) (high : 310 ≤ m)
    (near : ¬ |centerWeight L n j| ≤ (m:ℝ)/(6/5)) :
    40 < levelN n j ∧ m < q j := by
  have lp : 0 < (L:ℝ) := by exact_mod_cast (by omega : 0 < L)
  have pos : 0 < centerWeight L n j := (physical_centers (n:=n) lp j (by omega)).2.1.mpr jn
  rw [abs_of_pos pos] at near
  have mh : (310:ℝ) ≤ m := by exact_mod_cast high
  obtain ⟨lev,_,lb,_⟩ := C.large_center l hl hu jn (by linarith)
  exact ⟨lev, by exact_mod_cast (show (m:ℝ) < q j by linarith only [lb,near,pos])⟩

end
end SphericalDesigns.Mask.Tail
