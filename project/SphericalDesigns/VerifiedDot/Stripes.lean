import SphericalDesigns.VerifiedDot.Mask

/-! Repeated digit patterns for simultaneous integer calculations.
The patterns are expressed using shifts and Euclidean division. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 1000000

def ones (R n : ℕ) := (R^n-1)/(R-1)
def stripe (K n c : ℕ) := ones (2^K) n * c

variable {R K n : ℕ} {f g : ℕ → ℕ}

lemma word_scalar (R n c : ℕ) (f : ℕ → ℕ) :
    c * word R f n = word R (fun i => c * f i) n := by
  simp only [word_sum,mul_sum,mul_assoc]

lemma word_append (R n k : ℕ) (f : ℕ → ℕ) :
    word R f (n+k) = word R f n + R^n*word R (fun i => f (n+i)) k := by
  induction k with
  | zero => simp [word]
  | succ k ih =>
    rw [← Nat.add_assoc,word,word,ih,pow_add]
    ring

lemma constant_zero (R n : ℕ) : word R (fun _ => 0) n = 0 := by simp [word_sum]

lemma constant_full (r : 1 < R) (n : ℕ) :
    word R (fun _ => R-1) n = R^n-1 := by
  suffices word R (fun _ => R-1) n+1 = R^n by omega
  induction n with
  | zero => simp [word]
  | succ n ih =>
    rw [word,pow_succ,show R^n*R = R^n*(R-1+1) from congrArg _ (by omega : R = R-1+1)]
    linarith only [ih]

lemma ones_eq (r : 1 < R) (n : ℕ) : ones R n = word R (fun _ => 1) n := by
  unfold ones
  rw [←constant_full r]
  have h := word_scalar R n (R-1) (fun _ => 1)
  simp only [mul_one] at h
  rw [←h,Nat.mul_div_cancel_left _ (by omega)]

lemma stripe_eq (k : 0 < K) (n c : ℕ) :
    stripe K n c = word (2^K) (fun _ => c) n := by
  unfold stripe
  rw [ones_eq (one_lt_pow₀ (by decide) k.ne'),mul_comm,word_scalar]
  simp only [mul_one]

def stripDigit (R l i : ℕ) := if i/l%2 = 1 then R-1 else 0

lemma strip_block (r : 1 < R) {l : ℕ} (p : 0 < l) (a : ℕ) :
    word R (fun i => stripDigit R l (l*2*a+i)) (l*2) = R^l*(R^l-1) := by
  have div0 (i : ℕ) (hi : i < l) : (l*2*a+i)/l = 2*a := by
    rw [mul_assoc,Nat.mul_add_div p,Nat.div_eq_of_lt hi,add_zero]
  have div1 (i : ℕ) (hi : i < l) : (l*2*a+(l+i))/l = 2*a+1 := by
    rw [mul_assoc,Nat.mul_add_div p,Nat.add_div_left _ p,Nat.div_eq_of_lt hi,zero_add]
  have x : word R (fun i => stripDigit R l (l*2*a+i)) l = 0 := by
    rw [←constant_zero R l]
    apply word_congr
    intro i hi
    dsimp only [stripDigit]
    rw [div0 _ hi,if_neg (by omega)]
  have y : word R (fun i => stripDigit R l (l*2*a+(l+i))) l = R^l-1 := by
    rw [←constant_full r l]
    apply word_congr
    intro i hi
    dsimp only [stripDigit]
    rw [div1 _ hi,if_pos (by omega)]
  conv_lhs => arg 3;rw [mul_two]
  rw [word_append,x,y,zero_add]

def strips (R l a : ℕ) := (R^l*(R^l-1))*ones (R^(l*2)) a

lemma strips_eq (r : 1 < R) {l : ℕ} (p : 0 < l) (a : ℕ) :
    strips R l a = word R (stripDigit R l) (l*2*a) := by
  unfold strips
  rw [ones_eq (one_lt_pow₀ r (by positivity))]
  induction a with
  | zero => simp [word]
  | succ a ih =>
    rw [Nat.mul_succ (l*2) a,word_append R,strip_block r p,word,←ih,pow_mul]
    ring

end SphericalDesigns.VerifiedDot

