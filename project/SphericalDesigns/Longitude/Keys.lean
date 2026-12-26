import SphericalDesigns.Longitude.Rules

namespace SphericalDesigns.Construction.Staggered
open Finset
noncomputable section
set_option maxHeartbeats 700000

/-- A bin is oriented so the representative is positive. The two primary
positions 0 and -1 are both retained even in the half-period tie. -/
lemma primary_iff {q r m : ℕ} {k : ℤ} (hr : 0 < r) (half : 2*r ≤ q)
    (hm : m = ((r:ℤ) + k*q).natAbs) :
    (m = r ∨ m = q-r) ↔ k = 0 ∨ k = -1 := by
  have h := nearest_two (q := (q:ℤ)) (r := (r:ℤ)) (by omega) (by omega) k
  rw [Int.abs_eq_natAbs] at h
  omega

lemma adjacent_iff {q r m : ℕ} {k : ℤ} (hr : 0 < r) (half : 2*r < q)
    (hm : m = ((r:ℤ) + k*q).natAbs) :
    (m = q-r ∨ m = q+r) ↔ k = 1 ∨ k = -1 := by
  have h := outer_neighbors (q := (q:ℤ)) (r := (r:ℤ)) (by omega) (by omega) k
  rw [Int.abs_eq_natAbs] at h
  omega

lemma nearestWeight_le {q r m : ℕ} {k : ℤ} (hr : 0 < r) (half : 2*r < q)
    (hm : m = ((r:ℤ) + k*q).natAbs) :
    nearestWeight q r m ≤ nearest k := by
  have h0 : m = r ↔ k = 0 := by
    have a := primary_iff hr half.le hm
    have b := adjacent_iff hr half hm
    omega
  simp only [nearestWeight, nearest, h0, adjacent_iff hr half hm]
  split_ifs with a b
  · norm_num
  · norm_num
  · subst m
    exact mul_le_mul_of_nonpos_left (paper_dominates (by omega) half.le k
      (by rw [Int.abs_eq_natAbs]; omega)) (by norm_num)

/-- Any non-primary alias is paid for by the *rounded* factor in the paper.
This includes the unpaired position +1. -/
lemma secondary_le {q r m : ℕ} {k p : ℤ} {R : Rates} (hR : R.Valid)
    (hr : 0 < r) (half : 2*r ≤ q) (hm : m = ((r:ℤ) + k*q).natAbs)
    (hp : p = 0 ∨ p = -1) (hk : ¬(k = 0 ∨ k = -1)) :
    -R.tail * (paperPenalty m q : ℝ) ≤ largest R.avg R.loss R.tail p k := by
  have hn : k ≠ p := by omega
  rw [largest, if_neg hn, if_neg hk]
  have ht := neg_nonpos.mpr hR.1.lp.le
  split_ifs with h
  · simpa only [mul_one] using mul_le_mul_of_nonpos_left (penalty_pos m q) ht
  · subst m
    exact mul_le_mul_of_nonpos_left (paper_dominates (by omega) half k (by rw [Int.abs_eq_natAbs]; omega)) ht

def singleKey (d q r : ℕ) (k : ℤ) : ℝ :=
  if nearRule d q r then nearest k else
  match separateRate q r with
  | none => 0
  | some R => largest R.avg R.loss R.tail 0 k

def pairKey (d q r : ℕ) (north minus : Bool) (k : ℤ) : ℝ :=
  if nearRule d q r then nearest k else
  let R := pairRate d r north
  largest R.avg R.loss R.tail (if minus then -1 else 0) k

lemma singleKey_fits {q : ℕ} (pos : 0 < q) (d r K : ℕ) :
    Fits (classKeys K) (singleKey d q r) := by
  unfold singleKey
  by_cases u : nearRule d q r
  · simpa only [if_pos u] using nearest_fit K
  simp only [if_neg u]
  cases h : separateRate q r with
  | none => exact .discard fun _ _ => le_rfl
  | some R => exact two_prices K (separateRate_valid pos h).1.1 0 (.inl rfl)

lemma pairKey_fits (d q r K : ℕ) (north minus : Bool) :
    Fits (classKeys K) (pairKey d q r north minus) := by
  unfold pairKey
  by_cases u : nearRule d q r
  · simpa only [if_pos u] using nearest_fit K
  simp only [if_neg u]
  exact two_prices K (pairRate_valid d r north).1 _ (by split <;> simp)

lemma singleWeight_le {q d r m : ℕ} {k : ℤ} (hr : 0 < r) (half : 2*r ≤ q)
    (odd : d = 0 → Odd q) (hm : m = ((r:ℤ) + k*q).natAbs)
    (rad : radius q m = r) :
    singleWeight d q m ≤ singleKey d q r k := by
  have qp : 0 < q := by omega
  simp only [singleWeight, singleKey, rad, if_neg hr.ne']
  by_cases h : nearRule d q r
  · rw [if_pos h, if_pos h]
    exact nearestWeight_le hr (nearRule_strict qp half odd h) hm
  rw [if_neg h, if_neg h]
  cases hR : separateRate q r with
  | none => exact le_rfl
  | some R =>
    obtain ⟨v, strict, _⟩ := separateRate_valid qp hR
    have pri := primary_iff hr half hm
    have adj := adjacent_iff hr strict hm
    by_cases a : k = 0
    · have t : m = r := by omega
      simp [largest, a, t]
    by_cases b : k = -1
    · have t : m = q-r := by omega
      have n : m ≠ r := by omega
      simp only [if_neg n, if_pos t]
      simp [largest, b]
    have n : m ≠ r := by omega
    have u : m ≠ q-r := by omega
    simp only [if_neg n, if_neg u]
    exact secondary_le v hr half hm (.inl rfl) (by omega)

def pairScore (d q m : ℕ) (north : Bool) (x y : ℂ) : ℝ :=
  pairWeight d q m north false * ‖(x+y)/2‖^2 +
  pairWeight d q m north true * ‖(x-y)/2‖^2

lemma pairScore_le {q d r m : ℕ} {k : ℤ} (hr : 0 < r) (half : 2*r ≤ q)
    (odd : d = 0 → Odd q) (hm : m = ((r:ℤ) + k*q).natAbs)
    (rad : radius q m = r) (north : Bool) (x y : ℂ) :
    pairScore d q m north x y ≤
      pairKey d q r north false k * ‖(x+(-1:ℂ)^k*y)/2‖^2 +
      pairKey d q r north true k * ‖(x-(-1:ℂ)^k*y)/2‖^2 := by
  let u := (-1:ℂ)^k*y
  have ident : ‖(x+y)/2‖^2 + ‖(x-y)/2‖^2 = ‖(x+u)/2‖^2 + ‖(x-u)/2‖^2 := by
    have un : ‖u‖ = ‖y‖ := by simp [u, norm_zpow]
    have e := sum_half_energy x u
    rw [un, sum_half_energy x y] at e
    linarith only [e]
  simp only [pairScore, pairWeight, pairKey, rad, if_neg hr.ne', Bool.false_eq_true,
    if_true, if_false]
  by_cases h : nearRule d q r
  · simp only [if_pos h, ← mul_add]
    rw [ident]
    exact mul_le_mul_of_nonneg_right
      (nearestWeight_le hr (nearRule_strict (by omega) half odd h) hm) (by positivity)
  simp only [if_neg h, primary_iff hr half hm]
  by_cases p : k = 0 ∨ k = -1
  · rcases p with p|p
    · simp [p, largest]
    · simp [p, largest, sub_eq_add_neg, add_comm]
  rw [if_neg p, if_neg p, ← mul_add, ident, mul_add]
  exact add_le_add
    (mul_le_mul_of_nonneg_right
      (secondary_le (pairRate_valid d r north) hr half hm (.inl rfl) p) (sq_nonneg _))
    (mul_le_mul_of_nonneg_right
      (secondary_le (pairRate_valid d r north) hr half hm (.inr rfl) p) (sq_nonneg _))

end
end SphericalDesigns.Construction.Staggered
