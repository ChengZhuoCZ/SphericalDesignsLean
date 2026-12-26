import SphericalDesigns.Orbits.Fast.Product

/-! Separate the sign of an integer power. This removes repeated signed
multiplications for each monomial. -/
namespace SphericalDesigns.Orbits.Fast
noncomputable section
set_option maxHeartbeats 800000

def negative : ℤ → Bool
  | .ofNat _ => false
  | .negSucc _ => true

def flip (z : ℤ) (k : ℕ) : Bool :=
  negative z && Nat.beq (Nat.mod k 2) 1

def withSign (s : Bool) (x : ℕ) : ℤ := if s then -(x:ℤ) else x

lemma withSign_int (x : ℤ) : withSign (negative x) x.natAbs = x := by
  cases x <;> rfl

def pow (x : ℤ) (n : ℕ) := withSign (flip x n) (Nat.pow x.natAbs n)

lemma pow_eq (x : ℤ) (n : ℕ) : pow x n = x^n := by
  cases x with
  | ofNat k => exact Int.natCast_pow k n
  | negSucc k =>
    change (if Nat.beq (n%2) 1 then -(((k+1)^n:ℕ):ℤ) else (((k+1)^n:ℕ):ℤ)) =
      (-((k+1:ℕ):ℤ))^n
    rw [neg_pow]
    simp only [Nat.beq_eq,Int.natCast_pow]
    rcases Nat.even_or_odd n with e|e
    · simp [Nat.even_iff.mp e,e.neg_one_pow]
    · simp [Nat.odd_iff.mp e,e.neg_one_pow]

end
end SphericalDesigns.Orbits.Fast
