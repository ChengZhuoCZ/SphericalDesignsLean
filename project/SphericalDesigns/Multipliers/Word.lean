import SphericalDesigns.Stencil.Data

namespace SphericalDesigns.Construction.Multipliers
open Finset Stencil SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536

def entries (b X : ℕ) := collect 160 257 b 0 X
def copies (a : ℤ) := a*(stripe 160 257 1:ℤ)

lemma entries_eq {b : ℕ} (p : b+1 ≤ 160) (X : ℕ) :
    entries b X = zword 160 257 (signedLane 160 b X) := by
  simp only [entries,collect_eq p,add_zero]

lemma copies_eq (a : ℤ) : copies a = zword 160 257 (fun _ => a) := by
  rw [copies,stripe_eq (by decide : 0 < 160),zcast,zsmul]
  simp

def upperCheck (U Y : ℕ) :=
  small 160 257 58 (entries 57 U - entries 56 Y - copies (2^58)) &&
  small 160 257 58 (entries 57 U + entries 56 Y - copies (2^58))

def upper (U j : ℕ) := signedLane 160 57 U j

lemma upper_valid {U Y j : ℕ} (h : upperCheck U Y = true) (p : j < 257) :
    |raw Y j| ≤ upper U j := by
  simp only [upperCheck,Bool.and_eq_true,entries_eq (by decide : 57+1 ≤ 160),
    entries_eq (by decide : 56+1 ≤ 160),copies_eq,zadd,zsub] at h
  have b (i : ℕ) := abs_le.mp (signedLane_bound 160 57 U i)
  have c (i : ℕ) := abs_le.mp (signedLane_bound 160 56 Y i)
  have d := small_spec (by decide : 58+1 ≤ 160) (by
    intro i _
    have := b i
    have := c i
    rw [← lt_sub_iff_add_lt,abs_lt]
    omega) h.1 p
  have e := small_spec (by decide : 58+1 ≤ 160) (by
    intro i _
    have := b i
    have := c i
    rw [← lt_sub_iff_add_lt,abs_lt]
    omega) h.2 p
  rw [abs_le] at d e
  rw [raw,upper,abs_le];omega

abbrev Four := Fin 4 → ℕ
def sum4 (p : Fin 4 → ℤ) (b : ℕ) (Y : Four) :=
  p 0*entries b (Y 0)+p 1*entries b (Y 1)+p 2*entries b (Y 2)+p 3*entries b (Y 3)
def dot (p : Fin 4 → ℤ) (b : ℕ) (Y : Four) (j : ℕ) :=
  ∑ r : Fin 4, p r * signedLane 160 b (Y r) j

lemma sum4_eq (p : Fin 4 → ℤ) {b : ℕ} (h : b+1 ≤ 160) (Y : Four) :
    sum4 p b Y = zword 160 257 (dot p b Y) := by
  simp only [sum4,entries_eq h,zsmul,zadd]
  apply zcongr
  intro i _; rw [dot,Fin.sum_univ_four]

lemma dot_bound {p : Fin 4 → ℤ} (h : ∀ r, |p r| ≤ 2^75) (b : ℕ)
    (u : b ≤ 57) (Y : Four) (j : ℕ) : |dot p b Y j| ≤ 2^134 := by
  have v (r : Fin 4) (_ : r ∈ (univ : Finset (Fin 4))) :
      |p r * signedLane 160 b (Y r) j| ≤ 2^132 := by
    rw [abs_mul]
    refine (mul_le_mul (h r) (signedLane_bound ..) (abs_nonneg _) (by norm_num)).trans ?_
    exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 2) u)
      (show (0:ℤ) ≤ 2^75 by norm_num)).trans (by norm_num)
  exact (abs_sum_le_sum_abs ..).trans ((sum_le_sum v).trans (by norm_num))

def validWord (q : ℤ) (p : Fin 4 → ℤ) (b : ℕ) (X : Four) (Z : ℕ) :=
  small 160 257 77 (10^23 * entries 56 Z - sum4 p b X - copies q)

theorem word_valid {q : ℤ} (hq : |q| ≤ 2^110) {p : Fin 4 → ℤ}
    (hp : ∀ r, |p r| ≤ 2^75) {b : ℕ} (u : b ≤ 57) {X : Four} {Z j : ℕ}
    (h : validWord q p b X Z = true) (a : j < 257) :
    |10^23 * raw Z j - dot p b X j - q| ≤ 2^77 := by
  rw [validWord,entries_eq (by decide : 56+1 ≤ 160),sum4_eq p (by omega),copies_eq,zsmul,zsub,zsub] at h
  refine small_spec (by decide : 77+1 ≤ 160) ?_ h a
  intro i _
  have b := abs_le.mp (dot_bound hp b u X i)
  have f := abs_le.mp (signedLane_bound 160 56 Z i)
  rw [←lt_sub_iff_add_lt,abs_lt]
  rw [abs_le] at hq
  omega

end SphericalDesigns.Construction.Multipliers
