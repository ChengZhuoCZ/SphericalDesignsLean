import SphericalDesigns.VerifiedDot.Down

/-! Extract a contiguous block of signed coefficients and take
componentwise absolute values by parallel masks. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 1500000
variable {K n b s m : ℕ} {f : ℕ → ℤ}

def offsetWord (K n b : ℕ) (x : ℤ) : ℕ := (x + (stripe K n (2^b):ℤ)).toNat
def offsetDigit (b : ℕ) (f : ℕ → ℤ) (i : ℕ) := (f i + 2^b).toNat

lemma offset_digit (h : ∀ i < n, |f i| < 2^b) (i : ℕ) (u : i < n) :
    (offsetDigit b f i:ℤ) = f i + 2^b :=
  Int.toNat_of_nonneg (by have := (abs_lt.mp (h i u)).1;omega)

lemma offset_bound (h : ∀ i < n, |f i| < 2^b) (i : ℕ) (u : i < n) :
    offsetDigit b f i < 2^(b+1) := by
  have w := offset_digit h i u
  have t := (abs_lt.mp (h i u)).2
  have v : (2:ℤ)^b = ((2^b:ℕ):ℤ) := by simp
  rw [pow_succ]
  omega

lemma offset_eq (k : 0 < K) (h : ∀ i < n, |f i| < 2^b) :
    offsetWord K n b (zword K n f) = word (2^K) (offsetDigit b f) n := by
  apply_fun (Nat.cast (R:=ℤ)) using Nat.cast_injective
  rw [offsetWord,stripe_eq k,zcast,zcast,zadd]
  have e : zword K n (fun i => f i + ((2^b:ℕ):ℤ)) =
      zword K n (fun i => (offsetDigit b f i:ℤ)) :=
    zcongr (fun i u => by simp [offset_digit h i u])
  rw [e,←zcast,Int.toNat_natCast]

def block (K n b s m : ℕ) (z : ℤ) := collect K m b s (offsetWord K n b z)

theorem block_eq (k : b+1 ≤ K) (h : ∀ i < n, |f i| < 2^b) (cut : m+s ≤ n) :
    block K n b s m (zword K n f) = zword K m (fun i => f (i+s)) := by
  rw [block,collect_eq k,offset_eq (by omega) h]
  apply zcongr
  intro i u
  have a : i+s < n := by omega
  rw [signedLane,lane,digit_word (one_lt_pow₀ (by decide) (by omega))
    (fun j w => (offset_bound h j w).trans_le (Nat.pow_le_pow_right (by decide) k)) a,
    Nat.mod_eq_of_lt (offset_bound h _ a),offset_digit h _ a,add_sub_cancel_right]

def signWord (K n b x : ℕ) := takeWords K n 1 0 (x >>> b)
def positiveWord (K n b x : ℕ) :=
  ((2^b-1)*signWord K n b x) &&& x
def absWord (K n b : ℕ) (x : ℤ) : ℤ :=
  2*(positiveWord K n b (offsetWord K n b x):ℤ) - x

lemma sign_eq (k : b+1 ≤ K) (h : ∀ i < n, |f i| < 2^b) :
    signWord K n b (word (2^K) (offsetDigit b f) n) =
      word (2^K) (fun i => if 0 ≤ f i then 1 else 0) n := by
  rw [signWord,takeWords_eq (by omega) _ (by omega)]
  apply word_congr
  intro i u
  rw [add_zero,show 1=0+1 by rfl,low_after_shift (by omega),zero_add,lane,
    digit_word (one_lt_pow₀ (by decide) (by omega))
      (fun j w => (offset_bound h j w).trans_le (Nat.pow_le_pow_right (by decide) k)) u,
    Nat.mod_eq_of_lt (offset_bound h _ u)]
  have w := offset_digit h i u
  have v : (2:ℤ)^b = ((2^b:ℕ):ℤ) := by simp
  split
  · apply Nat.div_eq_of_lt_le <;> have p := offset_bound h i u <;>
      rw [pow_succ] at p <;> omega
  · exact Nat.div_eq_of_lt (by omega)

lemma positive_eq (k : b+1 ≤ K) (h : ∀ i < n, |f i| < 2^b) :
    positiveWord K n b (word (2^K) (offsetDigit b f) n) =
      word (2^K) (fun i => (f i).toNat) n := by
  have r : 1 < (2:ℕ)^K := one_lt_pow₀ (by decide) (by omega)
  have e : (2:ℕ)^b ≤ 2^K := Nat.pow_le_pow_right (by decide) (by omega)
  rw [positiveWord,sign_eq k h,word_scalar,word_and r (by intro i _;split <;> simp <;> omega)]
  apply word_congr
  intro i u
  rw [digit_word r (fun j w => (offset_bound h j w).trans_le
    (Nat.pow_le_pow_right (by decide) k)) u]
  have w := offset_digit h i u
  have v : (2:ℤ)^b = ((2^b:ℕ):ℤ) := by simp
  split
  · rw [mul_one,Nat.and_comm,Nat.and_two_pow_sub_one_eq_mod,
      show offsetDigit b f i = (f i).toNat + 2^b by omega,Nat.add_mod_right,
      Nat.mod_eq_of_lt (by have := (abs_lt.mp (h i u)).2;omega)]
  · rw [mul_zero,Nat.zero_and];omega

theorem absWord_eq (k : b+1 ≤ K) (h : ∀ i < n, |f i| < 2^b) :
    absWord K n b (zword K n f) = zword K n (fun i => |f i|) := by
  rw [absWord,offset_eq (by omega) h,positive_eq k h,zcast,zsmul,zsub]
  apply zcongr
  intro i _
  rcases le_total 0 (f i) with a|a
  · rw [abs_of_nonneg a];omega
  · rw [abs_of_nonpos a];omega

end SphericalDesigns.VerifiedDot
