import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Algebra.MvPolynomial.Degrees
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Topology.Algebra.MvPolynomial
import SphericalDesigns.Ranges

open MeasureTheory Metric Set
open scoped BigOperators ENNReal

namespace SphericalDesigns
noncomputable section

abbrev Ambient := EuclideanSpace ℝ (Fin 3)
abbrev Sphere2 := Metric.sphere (0 : Ambient) 1
abbrev Poly := MvPolynomial (Fin 3) ℝ

/-- Surface area induced by standard Euclidean volume via radial disintegration. -/
def area : Measure Sphere2 := (volume : Measure Ambient).toSphere

instance : IsFiniteMeasure area := by unfold area; infer_instance

theorem area_ne_zero : area ≠ 0 := by
  exact Measure.toSphere_ne_zero (volume : Measure Ambient)

/-- No arbitrary probability or atomic measure is a parameter of the theorem. -/
def normalizedArea : Measure Sphere2 := (area univ)⁻¹ • area

instance : IsProbabilityMeasure normalizedArea where
  measure_univ := by
    change (area univ)⁻¹ * area univ = 1
    exact ENNReal.inv_mul_cancel (Measure.measure_univ_ne_zero.mpr area_ne_zero)
      (measure_ne_top area univ)

def restrictPoly (p : Poly) (x : Sphere2) : ℝ :=
  MvPolynomial.eval (fun j => (x.val : Ambient) j) p

/-- Equal-weight polynomial exactness for a family indexed with its literal count. -/
def ExactTo {n : Nat} (t : Nat) (x : Fin n → Sphere2) : Prop :=
  ∀ p : Poly, p.totalDegree ≤ t →
    ((n : ℝ)⁻¹ * ∑ j, restrictPoly p (x j)) = ∫ y, restrictPoly p y ∂normalizedArea

def HasSquareDesign (t : Nat) : Prop :=
  ∃ x : Fin ((t+1)^2) → Sphere2, Function.Injective x ∧ ExactTo t x

/-- Faithful statement of the combined conjectural result (a definition, not a proof). -/
def ManuscriptClaim : Prop := ∀ t : Nat, 1 ≤ t → HasSquareDesign t

lemma exactTo_mono {n t u : Nat} {x : Fin n → Sphere2}
    (h : ExactTo t x) (hu : u ≤ t) : ExactTo u x :=
  fun p hp => h p (hp.trans hu)

/-- Discharge the constant test directly for every positive number of nodes. -/
lemma constant_exact {n : Nat} (hn : 0 < n) (x : Fin n → Sphere2) (c : ℝ) :
    (n : ℝ)⁻¹ * ∑ i, restrictPoly (MvPolynomial.C c) (x i) =
      ∫ y, restrictPoly (MvPolynomial.C c) y ∂normalizedArea := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hn)
  simp [restrictPoly, h]

end
end SphericalDesigns
