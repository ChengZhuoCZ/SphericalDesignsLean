import SphericalDesigns.VerifiedDot.Convolution

namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 1200000

def backward (K : ℕ) : ℕ → ℕ → ℕ
  | 0, X => X
  | b+1, X =>
    let q := (2^K)^(2^b)
    backward K b (X/q) + q * backward K b (X%q)

variable {K m b : ℕ} {f : ℕ → ℕ}

lemma backward_eq (k : 0 < K) (h : ∀ i < 2^b, f i < 2^K) :
    backward K b (word (2^K) f (2^b)) =
    word (2^K) (fun i => f (2^b-1-i)) (2^b) := by
  induction b generalizing f with
  | zero => simp [backward,word]
  | succ b ih =>
    have e : 2^(b+1)=2^b+2^b := by rw [pow_succ,mul_two]
    rw [backward,e,word_append,word_append]
    have hp : 0 < ((2:ℕ)^K)^(2^b) := by positivity
    rw [e] at h
    have a (i) (l : i < 2^b) := h i (by omega)
    have t := word_lt (one_lt_pow₀ (by decide) k.ne') a
    have u (i) (l : i < 2^b) := h (2^b+i) (by omega)
    simp only [Nat.add_mul_div_left _ _ hp,Nat.div_eq_of_lt t,zero_add,Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt t,ih a,ih u]
    exact congrArg₂ (·+·) (word_congr fun i l => congrArg f (by omega))
      (congrArg (_ * ·) (word_congr fun i l => congrArg f (by omega)))

def reverseZ (K b m : ℕ) (z : ℤ) :=
  (backward K b (offsetWord K (2^b) m z):ℤ) - (stripe K (2^b) (2^m):ℤ)

theorem reverseZ_eq {g : ℕ → ℤ} (k : m+1 ≤ K) (h : ∀ i < 2^b, |g i| < 2^m) :
    reverseZ K b m (zword K (2^b) g) =
      zword K (2^b) (fun i => g (2^b-1-i)) := by
  rw [reverseZ,offset_eq (by omega) h,backward_eq (by omega)
    (fun i l => (offset_bound h i l).trans_le (Nat.pow_le_pow_right (by decide) k)),
    stripe_eq (by omega),zcast,zcast,zsub]
  apply zcongr
  intro i hi
  rw [offset_digit h _ (by omega)]
  simp

end SphericalDesigns.VerifiedDot
