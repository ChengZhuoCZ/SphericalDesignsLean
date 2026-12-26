import SphericalDesigns.VerifiedDot.Stripes

/-! Simultaneous multiplication of digit i by i. Only one bitwise
intersection is needed per index bit. -/
namespace SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1000000

def bands (K n l : ℕ) := strips (2^K) l (n/(l*2)+1)
def weigh (K n X : ℕ) : ℕ → ℕ
  | 0 => 0
  | b+1 => weigh K n X b + 2^b * (X &&& bands K n (2^b))

variable {K n l i X : ℕ} {f : ℕ → ℕ}

lemma range_le (p : 0 < l) (n : ℕ) : n < l*2*(n/(l*2)+1) := by
  rw [mul_add,mul_one]
  have u := Nat.mod_add_div n (l*2)
  have t := Nat.mod_lt n (by omega : 0 < l*2)
  omega

lemma bands_digit (k : 0 < K) (p : 0 < l) (h : i < n) :
    digit (2^K) (bands K n l) i = stripDigit (2^K) l i := by
  have t : 1 < 2^K := one_lt_pow₀ (by decide) k.ne'
  rw [bands,strips_eq t p]
  exact digit_word t (by intros;unfold stripDigit;split <;> omega)
    (h.trans (range_le p n))

lemma get_band (k : 0 < K) (p : 0 < l) (u : ∀ i < n, f i < 2^K) :
    word (2^K) f n &&& bands K n l = word (2^K) (fun i => i/l%2*f i) n := by
  rw [word_and (one_lt_pow₀ (by decide) k.ne') u]
  apply word_congr
  intro i hi
  rw [bands_digit k p hi,stripDigit]
  rcases Nat.mod_two_eq_zero_or_one (i/l) with h|h
  · simp [h]
  · rw [if_pos h,h,one_mul,Nat.and_two_pow_sub_one_eq_mod,Nat.mod_eq_of_lt (u i hi)]

lemma weigh_mod (k : 0 < K) (u : ∀ i < n, f i < 2^K) (b : ℕ) :
    weigh K n (word (2^K) f n) b = word (2^K) (fun i => i%2^b*f i) n := by
  induction b with
  | zero => simp [weigh,Nat.mod_one,constant_zero]
  | succ b ih =>
    rw [weigh,get_band k (by positivity) u,word_scalar,ih,word_add,pow_succ]
    apply word_congr
    intro i _
    rw [Nat.mod_mul]
    ring

theorem weigh_word (k : 0 < K) (u : ∀ i < n, f i < 2^K) {b : ℕ} (h : n ≤ 2^b) :
    weigh K n (word (2^K) f n) b = word (2^K) (fun i => i*f i) n := by
  rw [weigh_mod k u]
  exact word_congr fun i hi => by rw [Nat.mod_eq_of_lt (hi.trans_le h)]

def takeWords (K n bits shift X : ℕ) :=
  stripe K n (2^bits-1) &&& (X >>> (K*shift))

def lane (K bits X i : ℕ) := digit (2^K) X i % 2^bits

lemma lane_lt (K bits X i : ℕ) : lane K bits X i < 2^bits :=
  Nat.mod_lt _ (by positivity)

lemma digit_shift (K X b i : ℕ) :
    digit (2^K) (X >>> (K*b)) i = digit (2^K) X (i+b) := by
  rw [digit,digit,Nat.shiftRight_eq_div_pow,pow_add,Nat.div_div_eq_div_mul,
    pow_mul,mul_comm ((2^K)^b)]

lemma takeWords_eq (k : 0 < K) (n : ℕ) {bits : ℕ} (u : bits ≤ K) (b X : ℕ) :
    takeWords K n bits b X = word (2^K) (fun i => lane K bits X (i+b)) n := by
  have l : 2^bits-1 < 2^K := by
    have t := Nat.pow_le_pow_right (by decide : 0 < 2) u
    have p : 0 < 2^bits := by positivity
    omega
  rw [takeWords,stripe_eq k,word_and (one_lt_pow₀ (by decide) k.ne') (fun _ _ => l)]
  apply word_congr
  intro i _
  rw [digit_shift,Nat.and_comm,Nat.and_two_pow_sub_one_eq_mod,lane]

end SphericalDesigns.VerifiedDot

