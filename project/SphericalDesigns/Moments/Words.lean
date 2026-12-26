import SphericalDesigns.Moments.Integer
import SphericalDesigns.VerifiedDot.ZIndex

/-! Integral rows use signed 768-bit fields. Every second field of a
384-bit input word has precisely this spacing. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure
set_option maxHeartbeats 1700000
set_option exponentiation.threshold 1600

def rowDigit (X j : ℕ) := signedLane 768 720 X j
def fields (n X s : ℕ) := collect 768 n 720 s X
def slice (n X i : ℕ) := collect 768 n 320 0 (X >>> (384*i))
def mulCol (n i : ℕ) (Y : ℤ) := (i:ℤ)*Y+2*zindex 768 n 12 750 Y
def mulEigen (n i : ℕ) (Y : ℤ) := mulCol n i (mulCol n (i+1) Y)
def mulOdd (n i : ℕ) (Y : ℤ) := 2*mulCol n i Y+Y

variable {i n j X : ℕ} {f : ℕ → ℤ}

lemma rowDigit_bound (X j : ℕ) : |rowDigit X j| ≤ 2^720 := signedLane_bound ..
lemma data_bound (X j : ℕ) : |data X j| ≤ 2^320 := signedLane_bound ..

lemma fields_eq (n X s : ℕ) : fields n X s = zword 768 n (fun j => rowDigit X (j+s)) :=
  collect_eq (by decide) .. 

lemma extract (i X j : ℕ) : signedLane 768 320 (X >>> (384*i)) j = data X (col i j) := by
  have e : lane 768 321 (X >>> (384*i)) j = lane 384 321 X (col i j) := by
    unfold lane digit col
    rw [Nat.mod_mod_of_dvd _ (pow_dvd_pow (2:ℕ) (by decide : 321 ≤ 768)),
      Nat.mod_mod_of_dvd _ (pow_dvd_pow (2:ℕ) (by decide : 321 ≤ 384)),
      Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,←pow_mul,←pow_add,←pow_mul]
    rw [show 384*i+768*j = 384*(i+2*j) by ring]
  exact congrArg (fun v : ℕ => (v:ℤ)-2^320) e

lemma slice_eq (n X i : ℕ) : slice n X i = zword 768 n (fun j => data X (col i j)) := by
  simp only [slice,collect_eq (by decide : 320+1 ≤ 768),add_zero,extract]

lemma mulCol_eq (u : n ≤ 1081) (i : ℕ) (b : ∀ j < n, |f j| ≤ 2^750) :
    mulCol n i (zword 768 n f) = zword 768 n (fun j => (col i j:ℤ)*f j) := by
  rw [mulCol,zindex_eq (by decide) (by omega) b,zsmul,zsmul,zadd]
  apply zcongr
  intro j _
  unfold col
  push_cast
  ring

lemma bump (i j : ℕ) : col (i+1) j = col i j+1 := by unfold col;omega

lemma mulEigen_eq (u : n ≤ 1081) (v : i ≤ 2162) (b : ∀ j < n, |f j| ≤ 2^730) :
    mulEigen n i (zword 768 n f) = zword 768 n (fun j => ze (col i j)*f j) := by
  rw [mulEigen,mulCol_eq u _ (fun j l => (b j l).trans (by norm_num)), mulCol_eq u]
  · apply zcongr
    intro j _
    rw [bump,ze]
    push_cast
    ring
  · intro j hj
    have e : col (i+1) j ≤ 5000 := by unfold col;omega
    rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg _)]
    exact (mul_le_mul (show (col (i+1) j:ℤ) ≤ 5000 by exact_mod_cast e)
      (b j hj) (abs_nonneg _) (by decide)).trans (by norm_num)

lemma mulOdd_eq (u : n ≤ 1081) (i : ℕ) (b : ∀ j < n, |f j| ≤ 2^750) :
    mulOdd n i (zword 768 n f) = zword 768 n (fun j => (2*(col i j:ℤ)+1)*f j) := by
  rw [mulOdd,mulCol_eq u i b,zsmul,zadd]
  apply zcongr
  intro j _
  ring

end SphericalDesigns.Construction.Moments
