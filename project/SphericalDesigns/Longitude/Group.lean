import SphericalDesigns.Longitude.Polygon

/-! A two-component group of polygons in the units of main proof p. 15. -/
namespace SphericalDesigns.Construction.Staggered
open Finset
noncomputable section
set_option maxHeartbeats 800000

/-- At the pole-facing level the absent second polygon has population zero.
Level 40 can always be treated as two separate polygons. -/
def admissible (d q p : ℕ) (s v : ℝ) : Prop :=
  (d = 0 → Odd q ∧ p = 0) ∧
  (d ≠ 0 → d ≠ 40 → p = q ∧ v = s + 1/2)

def siteNorm (x h : ℂ) : ℝ := ‖x‖^2 + ‖h‖^2

def solo (d q m : ℕ) (x h : ℂ) : ℝ :=
  2*q * (singleWeight d q m * siteNorm x h)

/-- Contribution to Eₘ. The inputs are the two meridional and azimuthal
amplitudes of one sign. A common unit phase can multiply both azimuthal
entries without affecting this contribution. -/
def signedRow (d q p m : ℕ) (x h y k : ℂ) : ℝ :=
  if d = 0 ∨ d = 40 then solo d q m x h + solo d p m y k
  else 4*q * (pairScore d q m true x y + pairScore d q m false h k)

lemma pairScore_unit (d q m : ℕ) (north : Bool) (z x y : ℂ) (hz : ‖z‖ = 1) :
    pairScore d q m north (z*x) (z*y) = pairScore d q m north x y := by
  simp only [pairScore, ← mul_add, ← mul_sub, mul_div_assoc, norm_mul, hz, one_mul]

lemma signedRow_unit (d q p m : ℕ) (u v x h y k : ℂ) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    signedRow d q p m (u*x) (v*h) (u*y) (v*k) = signedRow d q p m x h y k := by
  unfold signedRow
  split
  · simp only [solo, siteNorm, norm_mul, hu, hv, one_mul]
  · rw [pairScore_unit _ _ _ _ _ _ _ hu, pairScore_unit _ _ _ _ _ _ _ hv]

variable {t : ℕ}

/-- The sampled gradient for a real polynomial 2 Re Σ Aₘ exp(i m φ).
Only its meridional part has zero-mean motion imposed. -/
def polygonForm (q : ℕ) (s : ℝ) (A B : Fin t → ℂ) : ℝ :=
  4 * (centeredEnergy q s A + rawEnergy q s B)

lemma solo_form {d q : ℕ} (odd : d = 0 → q ≠ 0 → Odd q)
    (s : ℝ) (A B : Fin t → ℂ) :
    (∑ i, solo d q (order i) (A i) (B i)) ≤ polygonForm q s A B := by
  by_cases e : q = 0
  · subst q; simp [solo, polygonForm, centeredEnergy, rawEnergy]
  have o : d = 0 → Odd q := fun h => odd h e
  have a := single_polygon o s A
  have b := (single_polygon o s B).trans (centered_le_raw q s B)
  simp only [solo, siteNorm, mul_add, sum_add_distrib, ← mul_sum, polygonForm]
  linarith only [a,b]

/-- Actual longitude samples control the sum over all positive orders
simultaneously. No signs, polar terms or missing alias partners are assumed
away. The two phases are unrestricted at the exceptional split. -/
theorem group_lower {d q p : ℕ} {s v : ℝ} (ok : admissible d q p s v)
    (A B C D : Fin t → ℂ) :
    (∑ i, signedRow d q p (order i) (A i) (B i) (C i) (D i)) ≤
      polygonForm q s A B + polygonForm p v C D := by
  by_cases h : d = 0 ∨ d = 40
  · simp only [signedRow, if_pos h, sum_add_distrib]
    exact add_le_add
      (solo_form (fun h _ => (ok.1 h).1) s A B)
      (solo_form (fun h e => (e (ok.1 h).2).elim) v C D)
  obtain ⟨rfl, rfl⟩ := ok.2 (by omega) (by omega)
  have o : d = 0 → Odd p := fun z => (h (.inl z)).elim
  have a := paired_polygon o true s A C
  have b := (paired_polygon o false s B D).trans
    (add_le_add (centered_le_raw p s B) (centered_le_raw p (s+1/2) D))
  simp only [signedRow, if_neg h, ← mul_sum, sum_add_distrib, polygonForm]
  linarith only [a,b]

end
end SphericalDesigns.Construction.Staggered
