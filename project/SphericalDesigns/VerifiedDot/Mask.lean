import SphericalDesigns.VerifiedDot.Product

/-! Arbitrary packed column data, with a mask for frozen coordinates.
The mask clips active digits and replaces every frozen digit with its
offset, so its signed value is exactly zero. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 800000

variable {R n A B K : ℕ} {f g : ℕ → ℕ}

lemma digit_and (K X Y i : ℕ) :
    digit (2^K) (X &&& Y) i = digit (2^K) X i &&& digit (2^K) Y i := by
  simp only [digit,← Nat.pow_mul,← Nat.shiftRight_eq_div_pow,Nat.shiftRight_and_distrib,
    Nat.and_mod_two_pow]

lemma word_add (R n : ℕ) (f g : ℕ → ℕ) :
    word R f n + word R g n = word R (fun i => f i+g i) n := by
  simp only [word_sum,add_mul,sum_add_distrib]

lemma word_congr (e : ∀ i < n, f i = g i) : word R f n = word R g n := by
  rw [word_sum,word_sum]
  exact sum_congr rfl fun _ h => congrArg (· * _) (e _ (mem_range.mp h))

lemma word_and (r : 1 < 2^K) (h : ∀ i < n, f i < 2^K) (X : ℕ) :
    word (2^K) f n &&& X =
      word (2^K) (fun i => f i &&& digit (2^K) X i) n := by
  let Y := word (2^K) f n &&& X
  have lt : Y < (2^K)^n := Nat.and_le_left.trans_lt (word_lt r h)
  have e := word_digits r Y n
  rw [Nat.mod_eq_of_lt lt] at e
  exact e.symm.trans (word_congr fun i hi => by
    unfold Y; rw [digit_and,digit_word r h hi])

def bitMask (K B : ℕ) (active : ℕ → Bool) (n : ℕ) : ℕ :=
  word (2^K) (fun i => if active i then 2*B-1 else 0) n

def frozen (K B : ℕ) (active : ℕ → Bool) (n : ℕ) : ℕ :=
  word (2^K) (fun i => if active i then 0 else B) n

def column (K B : ℕ) (active : ℕ → Bool) (n data : ℕ) : ℕ :=
  (bitMask K B active n &&& data) + frozen K B active n

def entry (K B : ℕ) (active : ℕ → Bool) (data i : ℕ) : ℕ :=
  if active i then (2*B-1) &&& digit (2^K) data i else B

lemma column_word (r : 1 < 2^K) (b : 2*B < 2^K) (active : ℕ → Bool) (n data : ℕ) :
    column K B active n data = word (2^K) (entry K B active data) n := by
  unfold column bitMask frozen
  rw [word_and r (by intro i _; split <;> omega),word_add]
  apply word_congr
  intro i _
  cases h : active i <;> simp [entry,h]

lemma entry_bound (K B : ℕ) (active : ℕ → Bool) (data i : ℕ) :
    entry K B active data i ≤ 2*B := by
  unfold entry
  split
  · exact Nat.and_le_left.trans (by omega)
  · omega

def signed (K B : ℕ) (active : ℕ → Bool) (data i : ℕ) : ℤ :=
  (entry K B active data i : ℤ) - B

lemma signed_le (K B : ℕ) (active : ℕ → Bool) (data i : ℕ) :
    |signed K B active data i| ≤ (B:ℤ) := by
  have e := entry_bound K B active data i
  unfold signed
  rw [abs_le]
  constructor <;> omega

lemma signed_zero {active : ℕ → Bool} {i : ℕ} (h : active i = false) (K B data : ℕ) :
    signed K B active data i = 0 := by simp [signed,entry,h]

lemma reverse_checksum (r : 1 < R) (h : ∀ i < n, f i ≤ A) (small : n*A < R-1) :
    revWord R f n % (R-1) = ∑ i ∈ range n, f i := by
  induction n with
  | zero => simp [revWord]
  | succ n ih =>
    have lo := ih (fun i l => h i (by omega)) (by rw [Nat.succ_mul] at small; omega)
    have e : R % (R-1) = 1 % (R-1) := by
      have p := Nat.add_mod_right 1 (R-1)
      rwa [show 1+(R-1)=R by omega] at p
    have full : ∑ i ∈ range (n+1), f i < R-1 := (bounded_sum f _ h).trans_lt small
    rw [revWord,Nat.add_mod,Nat.mul_mod,e,← Nat.mul_mod,mul_one,lo]
    rw [sum_range_succ] at full ⊢
    rw [Nat.mod_eq_of_lt (show f n < R-1 by omega),Nat.mod_eq_of_lt full]

end SphericalDesigns.VerifiedDot
