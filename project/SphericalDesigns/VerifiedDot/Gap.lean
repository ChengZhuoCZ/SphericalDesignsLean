import SphericalDesigns.VerifiedDot.Index

/-! A simultaneous test of n two-sided inequalities. When A and B
are digit vectors, checking that A-B fits into a short unsigned field
per digit proves the inequalities even in the presence of potential
borrows. The proof uses uniqueness after adding back B. -/
namespace SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1000000

def narrow (K n b A B : ℕ) := Nat.ble B A && Nat.beq (takeWords K n b 0 (A-B)) (A-B)

variable {K n b i : ℕ} {f g : ℕ → ℕ}

theorem narrow_spec (k : 0 < K) (bk : b ≤ K) (hf : ∀ i < n, f i < 2^K)
    (hg : ∀ i < n, g i + 2^b ≤ 2^K)
    (c : narrow K n b (word (2^K) f n) (word (2^K) g n) = true) (lt : i < n) :
    g i ≤ f i ∧ f i < g i + 2^b := by
  simp only [narrow,Bool.and_eq_true,Nat.ble_eq,Nat.beq_eq,takeWords_eq k n bk,add_zero] at c
  let D := word (2^K) f n - word (2^K) g n
  let z := lane K b D
  have t : word (2^K) g n + word (2^K) z n = word (2^K) f n :=
    (congrArg (_ + ·) c.2).trans (Nat.add_sub_of_le c.1)
  rw [word_add] at t
  have h (j : ℕ) (l : j < n) : g j + z j < 2^K :=
    lt_of_lt_of_le (Nat.add_lt_add_left (lane_lt K b D j) _) (hg j l)
  have r : 1 < 2^K := one_lt_pow₀ (by decide) k.ne'
  have x := congrArg (fun u => digit (2^K) u i) t
  dsimp only at x
  rw [digit_word r h lt,digit_word r hf lt] at x
  rw [←x]
  exact ⟨Nat.le_add_right _ _,Nat.add_lt_add_left (lane_lt K b D i) _⟩

end SphericalDesigns.VerifiedDot

