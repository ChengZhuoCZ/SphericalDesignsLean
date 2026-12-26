import SphericalDesigns.Orbits.Fast.Core

/-! A natural-number comparison of the same dot-product errors. -/
namespace SphericalDesigns.Orbits.Fast
open VerifiedDot
noncomputable section
set_option maxHeartbeats 800000

def middle (K n x y : ℕ) :=
  Nat.mod (Nat.shiftRight (Nat.mul x y) (Nat.mul K (Nat.sub n 1))) (Nat.pow 2 K)

def offset (K A B x y : ℕ) :=
  Nat.add (Nat.mul (Nat.mod x (Nat.sub (Nat.pow 2 K) 1)) B)
    (Nat.mul A (Nat.mod y (Nat.sub (Nat.pow 2 K) 1)))

def dist (x y : ℕ) := Nat.add (Nat.sub x y) (Nat.sub y x)

def defect (K A B n delta x y u v : ℕ) :=
  dist (Nat.add (Nat.add delta (offset K A B x y)) (offset K A B u v))
    (Nat.add (Nat.add (middle K n x y) (middle K n u v)) (Nat.mul 2 (Nat.mul (Nat.mul n A) B)))

lemma defect_eq (K A B n delta x y u v : ℕ) :
    defect K A B n delta x y u v =
      ((delta:ℤ) - (packedDot K A B n x y + packedDot K A B n u v)).natAbs := by
  change (delta + offset K A B x y + offset K A B u v -
      (middle K n x y + middle K n u v + 2*(n*A*B))) +
    (middle K n x y + middle K n u v + 2*(n*A*B) -
      (delta + offset K A B x y + offset K A B u v)) =
    ((delta:ℤ) - ((↑(middle K n x y) + (↑(n*A*B:ℕ):ℤ) - ↑(offset K A B x y)) +
      (↑(middle K n u v) + (↑(n*A*B:ℕ):ℤ) - ↑(offset K A B u v)))).natAbs
  omega

variable (c : Cfg)

def zCol (j : ℕ) := masked c.K c.B c.activeZ c.n (c.C j)
def vCol (j : ℕ) := masked c.K c.B c.activeV c.n (c.rawV j)

def linear (i x u j : ℕ) :=
  Nat.ble (Nat.mul (Nat.mul 4 c.d)
    (Nat.add (defect c.K c.A c.B c.n (if Nat.beq i j then Nat.mul c.J c.H else 0)
       x (zCol c j) u (vCol c j)) (Nat.mul (Nat.mul 2 c.n) c.B))) (Nat.mul c.J c.H)

lemma linear_eq (i r k j : ℕ) :
    linear c i (c.rowZ r k) (c.rowV r k) j = c.checkLinear r k i j := by
  unfold linear zCol vCol
  simp only [defect_eq,masked_eq,Nat.beq_eq]
  apply Bool.eq_iff_iff.mpr
  rw [Nat.ble_eq, Cfg.checkLinear,decide_eq_true_eq]
  rfl

end
end SphericalDesigns.Orbits.Fast
