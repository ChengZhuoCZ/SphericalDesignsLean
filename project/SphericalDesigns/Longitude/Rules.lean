import SphericalDesigns.LongitudeRounding
import SphericalDesigns.NearestAlias
import SphericalDesigns.LongitudeTransfer
import Mathlib.Data.ZMod.ValMinAbs

/-! Main proof, pp. 16–17. The arguments to the tables are population of one
polygon, level (distance in groups from an end), and unsigned order. The
north flag selects the meridional derivative V. -/
namespace SphericalDesigns.Construction.Staggered
open Finset
noncomputable section

structure Rates where
  avg : ℝ
  loss : ℝ
  tail : ℝ

def pairRate (d r : ℕ) (north : Bool) : Rates :=
  if r ≤ 66 then
    if 17 ≤ d ∧ d ≤ 27 ∧ 41 ≤ r then ⟨0.2, 0.27, 30⟩ else ⟨0.32, 0.588236, 10.36⟩
  else if d ≤ 44 then
    if north then ⟨0.27, 0.378, 100⟩ else ⟨0.135, 0.16, 100⟩
  else if north then ⟨0.16, 0.194, 100⟩ else ⟨0.082, 0.091, 100⟩

/-- The last column, including the possible tie, discards the square. -/
def separateRate (q r : ℕ) : Option Rates :=
  if 1000*r ≤ 320*q then some ⟨0.025, 0.028, 4⟩
  else if 1000*r ≤ 380*q then some ⟨0.012, 0.0131, 4⟩
  else if 1000*r ≤ 410*q then some ⟨0.008, 0.0087, 4⟩
  else if 1000*r ≤ 435*q then some ⟨0.0053, 0.0058, 4⟩
  else if 1000*r ≤ 450*q then some ⟨0.0033, 0.0036, 4⟩
  else if 1000*r ≤ 470*q then some ⟨0.0025, 0.0027, 4⟩
  else none

def Rates.Valid (R : Rates) : Prop :=
  Good R.avg R.loss R.tail ∧ R.avg ≤ 0.6 ∧ R.loss ≤ 1 ∧ R.tail ≤ 100

lemma pairRate_valid (d r : ℕ) (north : Bool) : (pairRate d r north).Valid := by
  unfold pairRate
  split_ifs <;> norm_num [Rates.Valid] <;> constructor <;> norm_num

lemma separateRate_valid {q r : ℕ} {R : Rates} (pos : 0 < q) (h : separateRate q r = some R) :
    R.Valid ∧ 2*r < q ∧ R.tail = 4 := by
  unfold separateRate at h
  split_ifs at h <;> simp only [Option.some.injEq] at h
  all_goals first | contradiction | subst R
  all_goals refine ⟨⟨?_, ?_, ?_, ?_⟩, by omega, rfl⟩
  all_goals first | (constructor <;> norm_num) | norm_num

def radius (q m : ℕ) : ℕ := (m : ZMod q).valMinAbs.natAbs

lemma radius_signed (q : ℕ) (u : ℤ) :
    radius q u.natAbs = (u : ZMod q).valMinAbs.natAbs := by
  unfold radius
  rcases u.natAbs_eq with h | h
  · conv_rhs => rw [h, Int.cast_natCast]
  · conv_rhs => rw [h, Int.cast_neg, ZMod.natAbs_valMinAbs_neg, Int.cast_natCast]

lemma radius_small {m q : ℕ} (pos : 0 < q) (lt : m < q) :
    radius q m = min m (q - m) := by
  haveI : NeZero q := ⟨pos.ne'⟩
  rw [radius, ZMod.valMinAbs_natAbs_eq_min, ZMod.val_natCast, Nat.mod_eq_of_lt lt]

def nearRule (d q r : ℕ) : Prop :=
  d = 0 ∨ 100*r ≤ (if d = 1 then 19 else 22)*q

instance (d q r : ℕ) : Decidable (nearRule d q r) := by
  unfold nearRule
  infer_instance

lemma nearRule_strict {d q r : ℕ} (pos : 0 < q) (half : 2*r ≤ q)
    (odd : d = 0 → Odd q) (h : nearRule d q r) : 2*r < q := by
  rcases h with h|h
  · obtain ⟨j, hj⟩ := odd h
    omega
  · split at h <;> omega

def nearestWeight (q r m : ℕ) : ℝ :=
  if m = r then 0.6 else if m = q-r ∨ m = q+r then -3.75
  else -33 * (paperPenalty m q : ℝ)

/-- Lower coefficients for separate polygons. Only used on single rings
and at level 40, where the two populations may differ. -/
def singleWeight (d q m : ℕ) : ℝ :=
  let r := radius q m
  if r = 0 then 0 else if nearRule d q r then nearestWeight q r m
  else match separateRate q r with
  | none => 0
  | some R => if m = r then R.avg else if m = q-r then -R.loss
    else -R.tail * (paperPenalty m q : ℝ)

/-- Coefficients for the average and half-difference of a staggered pair. -/
def pairWeight (d q m : ℕ) (north diff : Bool) : ℝ :=
  let r := radius q m
  if r = 0 then 0 else if nearRule d q r then nearestWeight q r m
  else
    let R := pairRate d r north
    if m = r ∨ m = q-r then (if diff then -R.loss else R.avg)
    else -R.tail * (paperPenalty m q : ℝ)

lemma penalty_pos (m q : ℕ) : 1 ≤ (paperPenalty m q : ℝ) := by
  exact_mod_cast (one_le_pow₀ (le_max_left 1 (rounded m q - 1)) (n := 2))

lemma penalty_cap {m q : ℕ} (high : 310 ≤ m) (low : 13 ≤ q) :
    (paperPenalty m q : ℝ) ≤ ((m : ℝ) / 13)^2 := by
  have h := Nat.div_mul_le_self (2*m+q) (2*q)
  change rounded m q * (2*q) ≤ 2*m+q at h
  have b : max 1 (rounded m q-1)*13 ≤ m := by
    by_cases small : rounded m q ≤ 1
    · rw [max_eq_left (by omega)]
      omega
    · have l := Nat.sub_add_cancel (by omega : 1 ≤ rounded m q)
      have a := Nat.mul_le_mul_left (rounded m q - 1) low
      rw [max_eq_right (by omega)]
      rw [← l, Nat.add_mul] at h
      rw [Nat.mul_comm 2, ← Nat.mul_assoc] at h
      omega
  rw [paperPenalty, Nat.cast_pow]
  exact pow_le_pow_left₀ (by positivity) ((le_div_iff₀ (by norm_num : (0:ℝ) < 13)).mpr
    (by exact_mod_cast b)) 2

end
end SphericalDesigns.Construction.Staggered
