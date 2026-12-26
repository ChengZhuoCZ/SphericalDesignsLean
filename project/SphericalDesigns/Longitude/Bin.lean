import SphericalDesigns.Longitude.Keys
import SphericalDesigns.CenteredResidues

namespace SphericalDesigns.Construction.Staggered
open Finset Latitude.PhysicalMass954.BoxCert
noncomputable section
set_option maxHeartbeats 900000

variable {I : Type*} {q : ℕ} [NeZero q]

lemma classKeys_mem {K : ℕ} {k : ℤ} (bound : k.natAbs ≤ K) : k ∈ classKeys K := by
  by_cases h : 2 ≤ |k|
  · have b : |k| ≤ (K : ℤ) + 1 := by rw [Int.abs_eq_natAbs]; omega
    exact mem_insert_of_mem (mem_insert_of_mem (mem_insert_of_mem (outside_mem h b)))
  · rw [Int.abs_eq_natAbs] at h
    rcases (show k = 0 ∨ k = -1 ∨ k = 1 by omega) with a|a|a <;>
      simp [classKeys, a]

/-- A finite set can miss one, or both, of the closest orders. Restrict the
price certificate to exactly the orders occurring, with arbitrary bin depth. -/
lemma reindex_price [DecidableEq I] (U : Finset I) (k : I → ℤ) (hk : Set.InjOn k U)
    (w : ℤ → ℝ) (fits : ∀ K, Fits (classKeys K) w) (A : I → ℂ) (p : I → ℂ)
    (hp : ∀ i, ‖p i‖ = 1) :
    (∑ i ∈ U, w (k i) * ‖A i‖^2) ≤ ‖∑ i ∈ U, p i * A i‖^2 := by
  let K := U.sup (fun i => (k i).natAbs)
  have inc : ∀ i ∈ U, k i ∈ classKeys K :=
    fun _ hi => classKeys_mem (le_sup (f := fun j => (k j).natAbs) hi)
  have f := fits_reindex U _ k hk inc w (fits K)
  simpa only [norm_mul, hp, one_mul] using minorant U _ f (fun i => p i * A i)

/-- The index j gives the sign on the staggered ring. The index k is
oriented towards the positive representative for application of the tables. -/
lemma orient_bin (U : Finset I) (m : I → ℤ) (inj : Function.Injective m)
    (b : ZMod q) (nz : b ≠ 0) (hb : ∀ i ∈ U, (m i : ZMod q) = b) :
    ∃ (r : ℕ) (c : ℤ) (j k : I → ℤ), 0 < r ∧ 2*r ≤ q ∧ Set.InjOn k U ∧
      (∀ i ∈ U, m i = c + j i*q) ∧
      (∀ i ∈ U, (m i).natAbs = ((r:ℤ) + k i*q).natAbs) ∧
      (∀ i ∈ U, radius q (m i).natAbs = r) ∧
      ∀ i, (-1:ℂ)^(k i) = (-1:ℂ)^(j i) := by
  let c := b.valMinAbs
  let j := fun i => (m i - c) / q
  let k := fun i => if 0 ≤ c then j i else -j i
  have cn : c ≠ 0 := (ZMod.valMinAbs_eq_zero b).not.mpr nz
  have eq (i : I) (hi : i ∈ U) : m i = c + j i*q := by
    have h : (c : ZMod q) = (m i : ZMod q) := by rw [hb i hi]; exact b.coe_valMinAbs
    have e := Int.ediv_mul_cancel ((ZMod.intCast_eq_intCast_iff_dvd_sub c (m i) q).mp h)
    dsimp [j]
    omega
  have half : c.natAbs ≤ q / 2 := b.natAbs_valMinAbs_le
  refine ⟨c.natAbs, c, j, k, by omega, by omega, ?_, eq, ?_, ?_, ?_⟩
  · intro i hi i' hi' e
    have jj : j i = j i' := by
      by_cases s : 0 ≤ c <;> simpa [k, s] using e
    apply inj
    rw [eq i hi, eq i' hi', jj]
  · intro i hi
    rw [eq i hi]
    by_cases s : 0 ≤ c
    · simp [k, s, show (c.natAbs : ℤ) = c by omega]
    · simp only [k, if_neg s, show (c.natAbs : ℤ) = -c by omega, neg_mul, ← neg_add,
        Int.natAbs_neg]
  · intro i hi
    rw [radius_signed, hb i hi]
  · intro i
    unfold k
    split
    · rfl
    · rw [zpow_neg, ← inv_zpow, inv_neg, inv_one]

def binValue (U : Finset I) (m : I → ℤ) (q : ℕ) (s : ℝ) (A : I → ℂ) : ℂ :=
  ∑ i ∈ U, phaseZ (m i) (anchorAngle q s) * A i

lemma single_bin [DecidableEq I] {d : ℕ} (odd : d = 0 → Odd q)
    (U : Finset I) (m : I → ℤ) (inj : Function.Injective m) (b : ZMod q)
    (hb : ∀ i ∈ U, (m i : ZMod q) = b) (s : ℝ) (A : I → ℂ) :
    (∑ i ∈ U, singleWeight d q (m i).natAbs * ‖A i‖^2) ≤
      if b = 0 then 0 else ‖binValue U m q s A‖^2 := by
  by_cases n : b = 0
  · rw [if_pos n]
    exact le_of_eq (sum_eq_zero (fun i hi => by
      simp [singleWeight, radius_signed, hb i hi, n]))
  rw [if_neg n]
  obtain ⟨r, c, j, k, hr, half, hk, _, hm, rad, _⟩ := orient_bin U m inj b n hb
  have p : 0 < q := Nat.pos_of_ne_zero (NeZero.ne q)
  refine le_trans ?_ (reindex_price U k hk (singleKey d q r) (singleKey_fits p d r)
    A (fun i => phaseZ (m i) (anchorAngle q s)) (fun _ => unitZ ..))
  exact sum_le_sum (fun i hi =>
    mul_le_mul_of_nonneg_right (singleWeight_le hr half odd (hm i hi) (rad i hi)) (sq_nonneg _))

lemma paired_bin [DecidableEq I] {d : ℕ} (odd : d = 0 → Odd q) (north : Bool)
    (U : Finset I) (m : I → ℤ) (inj : Function.Injective m) (b : ZMod q)
    (hb : ∀ i ∈ U, (m i : ZMod q) = b) (s : ℝ) (A B : I → ℂ) :
    2 * (∑ i ∈ U, pairScore d q (m i).natAbs north (A i) (B i)) ≤
      if b = 0 then 0 else ‖binValue U m q s A‖^2 + ‖binValue U m q (s+1/2) B‖^2 := by
  by_cases n : b = 0
  · rw [if_pos n]
    have z (i : I) (hi : i ∈ U) : pairScore d q (m i).natAbs north (A i) (B i) = 0 := by
      simp [pairScore, pairWeight, radius_signed, hb i hi, n]
    rw [sum_eq_zero z, mul_zero]
  rw [if_neg n]
  obtain ⟨r, c, j, k, hr, half, hk, eq, hm, rad, parity⟩ := orient_bin U m inj b n hb
  have p : 0 < q := Nat.pos_of_ne_zero (NeZero.ne q)
  have e (a : ℝ) (v : I → ℂ) :
      binValue U m q a v = ∑ i ∈ U, phaseZ (c + j i*q) (anchorAngle q a) * v i :=
    sum_congr rfl (fun i hi => by rw [eq i hi])
  rw [e, e, paired_exact p]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  let φ := fun i => phaseZ (c + j i*q) (anchorAngle q s)
  have h (minus : Bool) (v : I → ℂ) := reindex_price U k hk (pairKey d q r north minus)
    (fun K => pairKey_fits d q r K north minus) v φ (fun _ => unitZ ..)
  apply le_trans _ (add_le_add (h false (fun i => (A i + (-1:ℂ)^(j i)*B i)/2))
                               (h true (fun i => (A i - (-1:ℂ)^(j i)*B i)/2)))
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  simpa only [parity i] using pairScore_le hr half odd (hm i hi) (rad i hi) north (A i) (B i)

end
end SphericalDesigns.Construction.Staggered
