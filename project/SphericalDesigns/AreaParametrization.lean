import SphericalDesigns.Restrictions
import SphericalDesigns.Orbits.Modes
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-!
# Surface area in spherical coordinates

A normalization check independent of the finite certificates. On the entire
test space the measure obtained from Euclidean volume gives exactly the
integral with area element sin θ dφ dθ, with θ measured from the north pole.
-/

open Real MeasureTheory
open scoped ComplexConjugate
namespace SphericalDesigns
namespace AreaParametrization
open Polar
noncomputable section
set_option maxHeartbeats 850000

theorem continuous_latlon : Continuous (Function.uncurry latlon) := by
  apply Continuous.subtype_mk
  apply (PiLp.continuous_toLp 2 (fun _ : Fin 3 => ℝ)).comp
  apply continuous_pi
  intro i
  fin_cases i
  · exact (Real.continuous_sin.comp continuous_fst).mul (Real.continuous_cos.comp continuous_snd)
  · exact (Real.continuous_sin.comp continuous_fst).mul (Real.continuous_sin.comp continuous_snd)
  · exact Real.continuous_cos.comp continuous_fst

def row (f : C(Sphere2,ℂ)) (θ : ℝ) : ℂ :=
  (sin θ : ℂ) * ∫ φ : ℝ in 0..2*π, f (latlon θ φ)

lemma continuous_row (f : C(Sphere2,ℂ)) : Continuous (row f) := by
  apply (Complex.continuous_ofReal.comp continuous_sin).mul
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun θ φ => f (latlon θ φ)) (f.continuous.comp continuous_latlon) 0 (2*π)

lemma inside (f : C(Sphere2,ℂ)) (θ : ℝ) :
    IntervalIntegrable (fun φ => f (latlon θ φ)) volume 0 (2*π) :=
  (f.continuous.comp (continuous_latlon.comp
    (continuous_const.prodMk continuous_id))).intervalIntegrable _ _

def difference : C(Sphere2,ℂ) →ₗ[ℂ] ℂ where
  toFun f := (∫ θ : ℝ in 0..π, row f θ) - (4 * (π : ℂ)) * ∫ p, f p ∂normalizedArea
  map_add' f g := by
    have h (θ : ℝ) : row (f+g) θ = row f θ + row g θ := by
      simp only [row, ContinuousMap.add_apply, intervalIntegral.integral_add (inside f θ)
        (inside g θ), mul_add]
    have i (u : C(Sphere2,ℂ)) : Integrable u normalizedArea :=
      integrableOn_univ.mp (u.continuous.continuousOn.integrableOn_compact isCompact_univ)
    simp only [h, ContinuousMap.add_apply, integral_add (i f) (i g),
      intervalIntegral.integral_add ((continuous_row f).intervalIntegrable _ _)
        ((continuous_row g).intervalIntegrable _ _)]
    ring
  map_smul' c f := by
    have h (θ : ℝ) : row (c • f) θ = c * row f θ := by
      simp only [row, ContinuousMap.smul_apply, smul_eq_mul, intervalIntegral.integral_const_mul]
      ring
    simp only [h, ContinuousMap.smul_apply, RingHom.id_apply, smul_eq_mul, integral_const_mul,
      intervalIntegral.integral_const_mul]
    ring

lemma frequency (m : ℕ) (hm : 0 < m) :
    (∫ φ : ℝ in 0..2*π, Complex.exp ((φ:ℂ) * Complex.I) ^ m) = 0 := by
  have n : (m:ℂ) * Complex.I ≠ 0 := mul_ne_zero (by exact_mod_cast hm.ne') Complex.I_ne_zero
  have h (φ : ℝ) : Complex.exp ((φ:ℂ) * Complex.I) ^ m =
      Complex.exp ((m:ℂ) * Complex.I * φ) := by
    rw [← Complex.exp_nat_mul]
    congr 1
    ring
  simp_rw [h]
  rw [integral_exp_mul_complex n]
  have e : (m:ℂ) * Complex.I * ((2*π : ℝ) : ℂ) =
      ((m:ℤ):ℂ) * (2 * π * Complex.I) := by push_cast; ring
  rw [e, Complex.exp_int_mul_two_pi_mul_I]
  simp

lemma height (k : ℕ) :
    (∫ θ : ℝ in 0..π, sin θ * (cos θ)^k) = ∫ z : ℝ in -1..1, z^k := by
  have h := intervalIntegral.integral_comp_mul_deriv (a := 0) (b := π)
    (g := fun x : ℝ => x^k) (f := cos) (f' := fun x : ℝ => -sin x)
    (fun x _ => hasDerivAt_cos x) (by fun_prop) (by fun_prop)
  have d (x : ℝ) : cos x ^ k * -sin x = -(sin x * cos x ^ k) := by ring
  simp only [Function.comp_apply, d, intervalIntegral.integral_neg, cos_zero, cos_pi] at h
  rw [show (∫ x : ℝ in 1..-1, x^k) = -(∫ x : ℝ in -1..1, x^k) from
    intervalIntegral.integral_symm _ _] at h
  exact neg_injective h

lemma zero_mode (k : ℕ) : difference ((coord 2)^k) = 0 := by
  have hr (θ : ℝ) : row ((coord 2)^k) θ =
      (2 * (π:ℂ)) * ((sin θ * (cos θ)^k : ℝ):ℂ) := by
    change (sin θ:ℂ) * (∫ _ : ℝ in 0..2*π, ((cos θ:ℂ)^k)) = _
    rw [intervalIntegral.integral_const, Complex.real_smul]
    push_cast
    ring
  change (∫ θ : ℝ in 0..π, row ((coord 2)^k) θ) -
    4 * (π:ℂ) * (∫ p : Sphere2, (coordinate 2 p:ℂ)^k ∂normalizedArea) = 0
  simp_rw [hr, intervalIntegral.integral_const_mul, intervalIntegral.integral_ofReal,
    height, ← Complex.ofReal_pow, integral_complex_ofReal, coordinate_z_uniform_powers]
  push_cast
  ring

lemma ring_vanish (m k : ℕ) (hm : 0 < m) (θ : ℝ) :
    (∫ φ : ℝ in 0..2*π, Orbits.wave m k (latlon θ φ)) = 0 := by
  have e (φ : ℝ) : Orbits.wave m k (latlon θ φ) =
      ((sin θ:ℂ)^m * (cos θ:ℂ)^k) * Complex.exp ((φ:ℂ) * Complex.I)^m := by
    rw [Orbits.wave, plus_latlon, mul_pow]
    change _ * (cos θ:ℂ)^k = _
    ring
  simp_rw [e, intervalIntegral.integral_const_mul, frequency m hm, mul_zero]

lemma plus_zero (m k : ℕ) : difference (plus^m * (coord 2)^k) = 0 := by
  by_cases h : m = 0
  · simpa [h] using zero_mode k
  have hm : 0 < m := Nat.pos_of_ne_zero h
  have r (θ : ℝ) : row (plus^m * (coord 2)^k) θ = 0 :=
    (congrArg ((sin θ:ℂ) * ·) (ring_vanish m k hm θ)).trans (mul_zero _)
  change (∫ θ : ℝ in 0..π, row (plus^m * (coord 2)^k) θ) -
    4 * (π:ℂ) * (∫ p : Sphere2, plus p^m * coord 2 p^k ∂normalizedArea) = 0
  simp_rw [r, longitude_plus_zero m hm (fun z => z^k)]
  simp

lemma minus_zero (m k : ℕ) : difference (minus^m * (coord 2)^k) = 0 := by
  by_cases h : m = 0
  · simpa [h] using zero_mode k
  have hm : 0 < m := Nat.pos_of_ne_zero h
  have r (θ : ℝ) : row (minus^m * (coord 2)^k) θ = 0 := by
    have e : (∫ φ : ℝ in 0..2*π, conj (Orbits.wave m k (latlon θ φ))) =
        conj (∫ φ : ℝ in 0..2*π, Orbits.wave m k (latlon θ φ)) := by
      simp only [intervalIntegral, integral_conj, map_sub]
    rw [ring_vanish m k hm θ, map_zero] at e
    simp_rw [Orbits.conjugate] at e
    exact (congrArg ((sin θ:ℂ) * ·) e).trans (mul_zero _)
  change (∫ θ : ℝ in 0..π, row (minus^m * (coord 2)^k) θ) -
    4 * (π:ℂ) * (∫ p : Sphere2, minus p^m * coord 2 p^k ∂normalizedArea) = 0
  simp_rw [r, longitude_minus_zero m hm (fun z => z^k)]
  simp

def liftReal : C(Sphere2,ℝ) →ₗ[ℝ] C(Sphere2,ℂ) where
  toFun f := ⟨fun p => (f p : ℂ), Complex.continuous_ofReal.comp f.continuous⟩
  map_add' f g := by ext p; simp
  map_smul' r f := by ext p; simp [Complex.real_smul]

lemma monomial (i j k : ℕ) : difference (liftReal (mon i j k)) = 0 := by
  have h : liftReal (mon i j k) = (coord 0)^i * (coord 1)^j * (coord 2)^k := by
    ext p
    change ((coordinate 0 p ^ i * coordinate 1 p ^ j * coordinate 2 p ^ k : ℝ) : ℂ) =
      (coordinate 0 p : ℂ)^i * (coordinate 1 p : ℂ)^j * (coordinate 2 p : ℂ)^k
    push_cast
    rfl
  rw [h]
  exact cartesian (i+j+k) difference plus minus (coord 2) (coord 0) (coord 1)
    plus_minus _ _ _ _ coord_x coord_y (fun m k _ => plus_zero m k)
      (fun m k _ => minus_zero m k) i j k le_rfl

lemma polynomial (p : Poly) : difference (liftReal (polyCM p)) = 0 := by
  rw [polyCM_sum, map_sum, map_sum]
  refine Finset.sum_eq_zero (fun d _ => ?_)
  rw [map_smul, LinearMap.map_smul_of_tower, monomial, smul_zero]

end
end AreaParametrization

open Polar AreaParametrization

/-- The ordinary, unnormalized surface integral, in polar and azimuthal angles. -/
theorem integral_area_latlon {t : ℤ} {f : Sphere2 → ℝ} (hf : f ∈ degreeRestrictions t) :
    (∫ y, f y ∂area) =
      ∫ θ : ℝ in 0..π, sin θ * ∫ φ : ℝ in 0..2*π, f (latlon θ φ) := by
  obtain ⟨p, _, rfl⟩ := hf
  have h := polynomial p
  change (∫ θ : ℝ in 0..π, ((sin θ):ℂ) *
      ∫ φ : ℝ in 0..2*π, ((restrictPoly p (latlon θ φ)):ℂ)) -
      (4 * (π:ℂ)) * (∫ y, ((restrictPoly p y):ℂ) ∂normalizedArea) = 0 at h
  simp_rw [intervalIntegral.integral_ofReal, ← Complex.ofReal_mul,
    intervalIntegral.integral_ofReal, integral_complex_ofReal] at h
  have eq : (∫ θ : ℝ in 0..π, sin θ * ∫ φ : ℝ in 0..2*π, restrictPoly p (latlon θ φ)) =
      (4*π) * ∫ y, restrictPoly p y ∂normalizedArea := by
    exact_mod_cast sub_eq_zero.mp h
  rw [eq, integral_normalizedArea]
  field_simp [Real.pi_ne_zero]

end SphericalDesigns

