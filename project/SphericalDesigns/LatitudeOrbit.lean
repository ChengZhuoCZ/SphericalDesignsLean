import SphericalDesigns.TrueHarmonicTests
import SphericalDesigns.RingAlias
open scoped BigOperators Polynomial
open Finset
namespace SphericalDesigns.Polar
noncomputable section

def rootUnity (q : ℕ) : ℂ := Complex.exp (2*Real.pi*Complex.I/(q:ℂ))
def longitude (q : ℕ) (j : ℕ) : ℝ := j*(2*Real.pi/q)
def onRing (q : ℕ) (p : Sphere2) (j : ℕ) : Sphere2 := sphereIso (zIso (longitude q j)) p

lemma longitude_phase (q j : ℕ) :
    Complex.exp (((longitude q j:ℝ):ℂ)*Complex.I) = (rootUnity q)^j := by
  unfold rootUnity longitude
  rw [←Complex.exp_nat_mul]
  congr 1;push_cast;ring

lemma onRing_plus (q : ℕ) (p : Sphere2) (j : ℕ) :
    plus (onRing q p j) = (rootUnity q)^j * plus p := by
  rw [onRing,zIso_plus,longitude_phase]
lemma onRing_minus (q : ℕ) (p : Sphere2) (j : ℕ) :
    minus (onRing q p j) = (rootUnity q)⁻¹^j * minus p := by
  rw [onRing,zIso_minus,Complex.ofReal_neg,neg_mul,Complex.exp_neg,longitude_phase, inv_pow]
lemma onRing_z (q : ℕ) (p : Sphere2) (j : ℕ) : coord 2 (onRing q p j)=coord 2 p := rfl

lemma onRing_injective (q : ℕ) (hq : q≠0) (p : Sphere2) (hp : plus p≠0) :
    Function.Injective (fun j : Fin q => onRing q p j) := by
  intro i j he
  have eqn := congrArg (fun y : Sphere2 => plus y) he
  simp only [onRing_plus] at eqn
  apply Fin.ext
  exact (Complex.isPrimitiveRoot_exp q hq).pow_inj i.isLt j.isLt (mul_right_cancel₀ hp eqn)

lemma alias_general (q m : ℕ) (ζ z : ℂ) (f : ℂ) (hζ : IsPrimitiveRoot ζ q) :
    (∑ j ∈ range q, (ζ^j*z)^m*f) = if q∣m then (q:ℂ)*(z^m*f) else 0 := by
  simp_rw [mul_pow,mul_assoc]
  rw [←sum_mul, regular_ring_alias q m ζ hζ];split_ifs <;> simp

/-- Every regular orbit contributes exactly its highest-order Fourier aliases.
The input is a genuine finite list of points on S² and the output is the
actual associated-Legendre sample residual, not a surrogate spectral matrix. -/
theorem orbit_mode_sum (q : ℕ) (hq : q≠0) (positive : Bool) (m k : ℕ) (p : Sphere2) :
    (∑ j : Fin q, modeFun positive m k (onRing q p j)) =
      if q∣m then (q:ℂ)*modeFun positive m k p else 0 := by
  change (∑ j : Fin q, (fun r : ℕ => modeFun positive m k (onRing q p r)) j) = _
  rw [Fin.sum_univ_eq_sum_range (fun r : ℕ => modeFun positive m k (onRing q p r))]
  simp only [modeFun,ContinuousMap.mul_apply,ContinuousMap.pow_apply,eval_at_latitude,onRing_z]
  cases positive
  · simp only [Bool.false_eq_true,↓reduceIte,onRing_minus]
    exact alias_general _ _ _ _ _ (Complex.isPrimitiveRoot_exp q hq).inv
  · simp only [↓reduceIte,onRing_plus]
    exact alias_general _ _ _ _ _ (Complex.isPrimitiveRoot_exp q hq)

end
end SphericalDesigns.Polar
