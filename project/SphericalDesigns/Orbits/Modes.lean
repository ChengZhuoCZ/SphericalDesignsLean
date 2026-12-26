import SphericalDesigns.LatitudeOrbit
import SphericalDesigns.PolarGeometry

/-! Cartesian powers for checking dihedral configurations. This avoids
normalization constants of the associated Legendre functions. -/
namespace SphericalDesigns.Orbits
open Finset Polar MeasureTheory
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 650000

def momentValue (m k : ℕ) : ℝ :=
  if m = 0 ∧ k % 2 = 0 then 1/((k:ℝ)+1) else 0

def wave (m k : ℕ) (p : Sphere2) : ℂ := plus p ^ m * coord 2 p ^ k

lemma power_integral (k : ℕ) :
    (∫ p : Sphere2, coordinate 2 p ^ k ∂normalizedArea) = momentValue 0 k := by
  rw [coordinate_z_uniform_powers,integral_pow]
  unfold momentValue
  rcases Nat.even_or_odd k with ⟨a,ha⟩|⟨a,ha⟩
  · rw [Odd.neg_one_pow (show Odd (k+1) from ⟨a,by omega⟩),if_pos (by omega)]
    ring
  · rw [Even.neg_one_pow (show Even (k+1) from ⟨a+1,by omega⟩),if_neg (by omega)]
    simp

lemma wave_area (m k : ℕ) :
    (∫ p : Sphere2, wave m k p ∂normalizedArea) = (momentValue m k:ℂ) := by
  by_cases z : m = 0
  · subst m
    simp only [wave,pow_zero,one_mul,coord,ContinuousMap.coe_mk,← Complex.ofReal_pow,
      integral_complex_ofReal,power_integral]
  · rw [momentValue,if_neg (by omega),Complex.ofReal_zero]
    exact longitude_plus_zero m (by omega) (fun u => u^k)

lemma conjugate (p : Sphere2) (m k : ℕ) :
    conj (wave m k p) = minus p ^ m * coord 2 p ^ k := by
  simp [wave,plus,minus,coord,sub_eq_add_neg]

/-- A labelled configuration of exactly the requested cardinality may
use any finite index type. Only nonconstant positive-sign powers are tested. -/
theorem from_waves {t : ℕ} {A : Type*} [Fintype A] (x : A → Sphere2)
    (size : Fintype.card A = (t+1)^2) (sep : Function.Injective x)
    (test : ∀ m k, 0 < m+k → m+k ≤ t →
      ∑ a, wave m k (x a) = (((t+1)^2:ℕ):ℂ) * (momentValue m k:ℂ)) :
    HasSquareDesign t := by
  let e := (Fintype.equivFinOfCardEq size).symm
  let y := x ∘ e
  have pos : (((t+1)^2:ℕ):ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by positivity)
  have all (m k : ℕ) (u : m+k ≤ t) :
      ∑ a, wave m k (y a) = (((t+1)^2:ℕ):ℂ) * (momentValue m k:ℂ) := by
    by_cases h : 0 < m+k
    · exact (Equiv.sum_comp e (fun i => wave m k (x i))).trans (test m k h u)
    · have e1 : m = 0 := by omega
      have e2 : k = 0 := by omega
      simp [e1,e2,wave,momentValue]
  refine ⟨y,sep.comp e.injective,exactTo_of_modes y ?_ ?_⟩
  · intro m k u
    change _ * (∑ a, wave m k (y a)) - ∫ p, wave m k p ∂normalizedArea = 0
    rw [all m k u,wave_area,inv_mul_cancel_left₀ pos,sub_self]
  · intro m k u
    change _ * (∑ a, minus (y a)^m * coord 2 (y a)^k) -
      ∫ p, minus p ^ m * coord 2 p ^ k ∂normalizedArea = 0
    simp_rw [← conjugate,← map_sum,all m k u,integral_conj,wave_area]
    rw [map_mul,Complex.conj_natCast,inv_mul_cancel_left₀ pos,sub_self]

lemma ring_wave (g m k : ℕ) (hg : 0 < g) (p : Sphere2) :
    ∑ j : Fin g, wave m k (onRing g p j) =
      if g ∣ m then (g:ℂ)*wave m k p else 0 := by
  rw [Fin.sum_univ_eq_sum_range (fun j => wave m k (onRing g p j))]
  simp only [wave,onRing_plus,onRing_z]
  exact alias_general _ _ _ _ _ (Complex.isPrimitiveRoot_exp g hg.ne')

end
end SphericalDesigns.Orbits
