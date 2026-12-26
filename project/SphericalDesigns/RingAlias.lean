import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic
namespace SphericalDesigns
open Finset
open scoped BigOperators
/-- Genuine discrete Fourier law for a regular latitude ring of q points,
including precisely the resonant orders. -/
theorem regular_ring_alias (q m : ℕ) (ζ : ℂ) (hζ : IsPrimitiveRoot ζ q) :
    (∑ j ∈ range q, (ζ^j)^m) = if q ∣ m then (q : ℂ) else 0 := by
  have eh (j : ℕ) : (ζ^j)^m = (ζ^m)^j := by simp only [←pow_mul,Nat.mul_comm j m]
  simp_rw [eh]
  split_ifs with hd
  · simp [(hζ.pow_eq_one_iff_dvd _).mpr hd]
  · rw [geom_sum_eq (fun h => hd ((hζ.pow_eq_one_iff_dvd _).mp h)),
      ←eh q, hζ.pow_eq_one, one_pow,sub_self,zero_div]

/-- A rotation of the ring by any longitude and a common radial factor do
not prevent exact cancellation. Works also at the poles and at order zero. -/
theorem rotated_ring_alias (q m : ℕ) (hq : q ≠ 0) (u : ℂ) :
    (∑ j ∈ range q, (u*(Complex.exp (2*Real.pi*Complex.I/(q:ℂ)))^j)^m) =
      if q ∣ m then (q : ℂ)*u^m else 0 := by
  simp_rw [mul_pow]
  rw [←Finset.mul_sum, regular_ring_alias q m _ (Complex.isPrimitiveRoot_exp q hq)]
  split_ifs <;> simp [mul_comm]
end SphericalDesigns
