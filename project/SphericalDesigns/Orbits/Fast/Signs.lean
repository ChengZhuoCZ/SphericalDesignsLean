import SphericalDesigns.Orbits.Fast.Power

/-! Products of signed magnitudes and a certified shift for floor
division. This is a natural arithmetic implementation of the same
integer equations. -/
namespace SphericalDesigns.Orbits.Fast

set_option maxHeartbeats 800000
structure Mag where
  sign : Bool
  value : ℕ

namespace Mag
def ofInt (x : ℤ) : Mag := ⟨negative x,x.natAbs⟩
def power (x : ℤ) (k : ℕ) : Mag := ⟨flip x k,Nat.pow x.natAbs k⟩
def eval (a : Mag) : ℤ := withSign a.sign a.value
def mul (x y : Mag) : Mag := ⟨x.sign ^^ y.sign,Nat.mul x.value y.value⟩
def scale (x : Mag) (n : ℕ) : Mag := ⟨x.sign,Nat.mul n x.value⟩
def lhs (x : Mag) : ℕ := bif x.sign then 0 else x.value
def rhs (x : Mag) : ℕ := bif x.sign then x.value else 0

lemma eval_mul (x y : Mag) : (x.mul y).eval = x.eval * y.eval := by
  change withSign (x.sign ^^ y.sign) (x.value*y.value) = _
  unfold eval withSign
  cases x.sign <;> cases y.sign <;> simp

lemma eval_scale (x : Mag) (n : ℕ) : (x.scale n).eval = n * x.eval := by
  change withSign x.sign (n*x.value) = _
  unfold eval withSign
  cases x.sign <;> simp

lemma eval_int (x : ℤ) : (ofInt x).eval = x := withSign_int x
lemma eval_power (x : ℤ) (n : ℕ) : (power x n).eval = x^n := pow_eq x n
lemma decompose (x : Mag) : (x.lhs:ℤ) - x.rhs = x.eval := by
  unfold eval withSign lhs rhs
  cases x.sign <;> simp

end Mag

def quotient (A D p n : ℕ) : ℕ :=
  Nat.div (Nat.sub (Nat.add (Nat.mul A D) p) n) D

def inside (A q : ℕ) := Nat.ble 1 q && Nat.ble q (Nat.mul 2 A)

lemma quotient_eq {A D p n : ℕ} (d : 0 < D) (h : 0 < quotient A D p n) :
    (↑(quotient A D p n):ℤ) = ((p:ℤ)-n) / D + A := by
  change 0 < (A*D + p - n) / D at h
  have fit : n ≤ A*D + p := by
    by_contra! bad
    rw [Nat.sub_eq_zero_of_le bad.le,Nat.zero_div] at h
    omega
  change (↑((A*D + p - n)/D):ℤ) = _
  rw [Int.natCast_ediv,Int.ofNat_sub fit,Int.natCast_add,Int.natCast_mul,
    show (A:ℤ)*D + p - n = ((p:ℤ)-n) + A*D by ring,
    Int.add_mul_ediv_right _ _ (by omega)]

lemma quotient_ok {A D p n : ℕ} {z : ℤ} (d : 0 < D)
    (h : inside A (quotient A D p n) = true) (e : (p:ℤ)-n = z) :
    (z/D).natAbs ≤ A ∧ quotient A D p n = (z/D + (A:ℤ)).toNat := by
  simp only [inside,Bool.and_eq_true,Nat.ble_eq] at h
  have b : quotient A D p n ≤ 2*A := h.2
  have f := quotient_eq d h.1
  rw [e] at f
  omega

end SphericalDesigns.Orbits.Fast
