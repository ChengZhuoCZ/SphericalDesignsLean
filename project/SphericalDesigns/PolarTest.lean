import SphericalDesigns.Moments
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Analysis.Complex.Basic

open Set MeasureTheory
open scoped BigOperators
namespace SphericalDesigns
namespace Polar
noncomputable section
variable {A : Type*} [CommRing A] [Algebra ℂ A]

/-- On the unit sphere, the two conjugate horizontal coordinates satisfy
a b = 1-z². Cancel matching factors of a and b, preserving the full
total-degree bound. -/
theorem mixed (t : Nat) (D : A →ₗ[ℂ] ℂ) (a b z : A) (hab : a*b=1-z^2)
    (ha : ∀ m k, m+k≤t → D (a^m*z^k)=0)
    (hb : ∀ m k, m+k≤t → D (b^m*z^k)=0) :
    ∀ m n k, m+n+k ≤ t → D (a^m*b^n*z^k)=0 := by
  intro m
  induction m with
  | zero =>
    intro n k ht; simpa using hb n k (by omega)
  | succ m ih =>
    intro n k ht
    cases n with
    | zero => simpa using ha (m+1) k (by omega)
    | succ n =>
      have h : a^(m+1)*b^(n+1)*z^k = a^m*b^n*z^k-a^m*b^n*z^(k+2) := by
        calc _ = a^m*b^n*z^k*(a*b) := by ring
             _ = _ := by rw [hab]; ring
      rw [h,map_sub,ih n k (by omega),ih n (k+2) (by omega),sub_zero]

/-- x and y are linear combinations of the two horizontal coordinates a and b.
This reduction needs only longitude orders ±m, never a numerical change of basis. -/
theorem cartesian (t : Nat) (D : A →ₗ[ℂ] ℂ) (a b z x y : A)
    (hab : a*b=1-z^2)
    (ca cb da db : ℂ) (hx : x = ca • a + cb • b) (hy : y = da • a + db • b)
    (ha : ∀ m k, m+k≤t → D (a^m*z^k)=0)
    (hb : ∀ m k, m+k≤t → D (b^m*z^k)=0) :
    ∀ i j k, i+j+k≤t → D (x^i*y^j*z^k)=0 := by
  have aux : ∀ i j, ∀ m n k, i+j+m+n+k ≤ t →
      D (x^i*y^j*a^m*b^n*z^k)=0 := by
    intro i
    induction i with
    | zero =>
      intro j
      induction j with
      | zero =>
        intro m n k ht
        simpa using mixed t D a b z hab ha hb m n k (by omega)
      | succ j ih =>
        intro m n k ht
        have eqn : x^0*y^(j+1)*a^m*b^n*z^k =
          da • (x^0*y^j*a^(m+1)*b^n*z^k) + db • (x^0*y^j*a^m*b^(n+1)*z^k) := by
          calc _ = y * (x^0*y^j*a^m*b^n*z^k) := by ring
               _ = _ := by
                 conv_lhs => lhs; rw [hy]
                 simp only [Algebra.smul_def]
                 ring
        rw [eqn,map_add,map_smul,map_smul,ih (m+1) n k (by omega),
          ih m (n+1) k (by omega),smul_zero,smul_zero,add_zero]
    | succ i ih =>
      intro j m n k ht
      have eqn : x^(i+1)*y^j*a^m*b^n*z^k =
        ca • (x^i*y^j*a^(m+1)*b^n*z^k) + cb • (x^i*y^j*a^m*b^(n+1)*z^k) := by
        calc _ = x * (x^i*y^j*a^m*b^n*z^k) := by ring
             _ = _ := by
               conv_lhs => lhs; rw [hx]
               simp only [Algebra.smul_def]
               ring
      rw [eqn,map_add,map_smul,map_smul,ih j (m+1) n k (by omega),
        ih j m (n+1) k (by omega),smul_zero,smul_zero,add_zero]
  intro i j k ht
  simpa using aux i j 0 0 k (by omega)

def coord (j : Fin 3) : C(Sphere2,ℂ) :=
  ⟨fun p => (coordinate j p : ℂ), Complex.continuous_ofReal.comp (coordinate j).continuous⟩

def plus : C(Sphere2,ℂ) := coord 0 + Complex.I • coord 1
def minus : C(Sphere2,ℂ) := coord 0 - Complex.I • coord 1

lemma plus_minus : plus * minus = 1 - (coord 2)^2 := by
  ext p
  have h : ((coordinate 0 p:ℂ))^2+(coordinate 1 p:ℂ)^2+(coordinate 2 p:ℂ)^2=1 := by
    exact_mod_cast coords_sq p
  change (↑(coordinate 0 p) + Complex.I * ↑(coordinate 1 p))*
    (↑(coordinate 0 p) - Complex.I * ↑(coordinate 1 p)) = 1-(↑(coordinate 2 p))^2
  linear_combination h - (↑(coordinate 1 p):ℂ)^2 * Complex.I_sq

lemma coord_x : coord 0 = (1/2:ℂ) • plus + (1/2:ℂ) • minus := by
  ext p
  change _ = (1/2:ℂ) * (_ + Complex.I * _) + (1/2:ℂ) * (_ - Complex.I * _)
  dsimp [plus,minus,coord]
  ring

lemma coord_y : coord 1 = (-Complex.I/2) • plus + (Complex.I/2) • minus := by
  ext p
  change _ = (-Complex.I/2) * (_ + Complex.I * _) + (Complex.I/2) * (_ - Complex.I * _)
  dsimp [plus,minus,coord]
  linear_combination ((coordinate 1 p):ℂ) * Complex.I_sq

def discrepancy {n : Nat} (nodes : Fin n → Sphere2) : C(Sphere2,ℂ) →ₗ[ℂ] ℂ where
  toFun f := (n:ℂ)⁻¹ * (∑ i, f (nodes i)) - ∫ p, f p ∂normalizedArea
  map_add' f g := by
    have it (u : C(Sphere2,ℂ)) : Integrable u normalizedArea :=
      integrableOn_univ.mp <| u.continuous.continuousOn.integrableOn_compact isCompact_univ
    simp only [ContinuousMap.add_apply, Finset.sum_add_distrib, mul_add, integral_add (it f) (it g)]
    ring
  map_smul' r f := by
    simp only [ContinuousMap.smul_apply, RingHom.id_apply, smul_eq_mul, ← Finset.mul_sum,
      integral_const_mul]
    ring

/-- Vanishing of the moment discrepancy on positive and negative angular modes,
with arbitrary compatible powers of the vertical coordinate, already implies
exactness for *all real test polynomials* on the canonical measured sphere. -/
theorem exactTo_of_modes {n t : Nat} (nodes : Fin n → Sphere2)
    (ha : ∀ m k, m+k≤t → discrepancy nodes (plus^m*(coord 2)^k)=0)
    (hb : ∀ m k, m+k≤t → discrepancy nodes (minus^m*(coord 2)^k)=0) : ExactTo t nodes := by
  apply exactTo_of_reduced
  intro i j k ht _
  have h := cartesian t (discrepancy nodes) plus minus (coord 2) (coord 0) (coord 1)
    plus_minus _ _ _ _ coord_x coord_y ha hb i j k ht
  change _ - _ = (0:ℂ) at h
  change (n:ℂ)⁻¹*(∑ l, ((coordinate 0 (nodes l):ℂ)^i*(coordinate 1 (nodes l):ℂ)^j*
    (coordinate 2 (nodes l):ℂ)^k)) - (∫ p, (coordinate 0 p:ℂ)^i*(coordinate 1 p:ℂ)^j*
    (coordinate 2 p:ℂ)^k ∂normalizedArea) = 0 at h
  simp only [←Complex.ofReal_pow, ←Complex.ofReal_mul, ←Complex.ofReal_sum,
    integral_complex_ofReal] at h
  change (n:ℝ)⁻¹*(∑ l, (coordinate 0 (nodes l))^i*(coordinate 1 (nodes l))^j*(coordinate 2 (nodes l))^k) -
    (∫ p, (coordinate 0 p)^i*(coordinate 1 p)^j*(coordinate 2 p)^k ∂normalizedArea) = 0
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sub, Complex.ofReal_mul, Complex.ofReal_inv, Complex.ofReal_natCast, Complex.ofReal_zero]
  exact h

end
end Polar
end SphericalDesigns
