import SphericalDesigns.AreaParametrization
import Mathlib.Topology.ContinuousMap.StoneWeierstrass

/-!
# Identification of the surface area measure

The integral formula extends to every continuous function on the unit
sphere by density of real polynomial restrictions.
-/
open Real MeasureTheory
namespace SphericalDesigns
namespace AreaParametrization
open Polar
noncomputable section
set_option maxHeartbeats 800000

def restrictions : Subalgebra ℝ C(Sphere2,ℝ) where
  carrier := Set.range polyCM
  mul_mem' := by
    rintro _ _ ⟨p, rfl⟩ ⟨q, rfl⟩
    exact ⟨p*q, ContinuousMap.ext fun x => map_mul (MvPolynomial.eval (fun i => x.val i)) p q⟩
  add_mem' := by
    rintro _ _ ⟨p, rfl⟩ ⟨q, rfl⟩
    exact ⟨p+q, ContinuousMap.ext fun x => map_add (MvPolynomial.eval (fun i => x.val i)) p q⟩
  algebraMap_mem' c := by
    refine ⟨MvPolynomial.C c, ?_⟩
    ext x
    simp [polyCM, restrictPoly]

lemma separates : restrictions.SeparatesPoints := by
  intro x y h
  obtain ⟨i, hi⟩ : ∃ i : Fin 3, x.val i ≠ y.val i := by
    by_contra! u
    exact h (Subtype.ext (by ext j; exact u j))
  refine ⟨_, ⟨coordinate i, ?_, rfl⟩, hi⟩
  refine ⟨MvPolynomial.X i, ?_⟩
  ext p
  simp [polyCM, restrictPoly, coordinate]

lemma continuous_integral_area : Continuous fun f : C(Sphere2,ℝ) => ∫ p, f p ∂area := by
  have hi (f : C(Sphere2,ℝ)) : Integrable f area :=
    integrableOn_univ.mp (f.continuous.continuousOn.integrableOn_compact isCompact_univ)
  apply LipschitzWith.continuous (K := ⟨area.real Set.univ, measureReal_nonneg⟩)
  rw [lipschitzWith_iff_dist_le_mul]
  intro f g
  rw [dist_eq_norm, dist_eq_norm, ← integral_sub (hi f) (hi g), mul_comm]
  exact norm_integral_le_of_norm_le_const
    (Filter.Eventually.of_forall (fun x => (f-g).norm_coe_le_norm x))

def spherical (f : C(Sphere2,ℝ)) : ℝ :=
  ∫ θ : ℝ in 0..π, sin θ * ∫ φ : ℝ in 0..2*π, f (latlon θ φ)

lemma continuous_spherical : Continuous spherical := by
  have hi : Continuous fun w : C(Sphere2,ℝ) × ℝ =>
      ∫ φ : ℝ in 0..2*π, w.1 (latlon w.2 φ) := by
    have hg : Continuous (fun u : (C(Sphere2,ℝ) × ℝ) × ℝ => u.1.1) := continuous_fst.fst
    have ha : Continuous (fun u : (C(Sphere2,ℝ) × ℝ) × ℝ => (u.1.2, u.2)) :=
      continuous_fst.snd.prodMk continuous_snd
    have hl := continuous_latlon.comp ha
    simp only [Function.comp_def, Function.uncurry] at hl
    have he := hg.eval hl
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      (f := fun (w : C(Sphere2,ℝ) × ℝ) φ => w.1 (latlon w.2 φ)) he 0 (2*π)
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun (g : C(Sphere2,ℝ)) θ => sin θ * ∫ φ : ℝ in 0..2*π, g (latlon θ φ))
    ((continuous_sin.comp continuous_snd).mul hi) 0 π

end
end AreaParametrization

open AreaParametrization Polar

/-- Ordinary surface area is sin θ dφ dθ on the full space of continuous functions. -/
theorem surface_measure_formula {f : Sphere2 → ℝ} (hf : Continuous f) :
    (∫ y, f y ∂area) =
      ∫ θ : ℝ in 0..π, sin θ * ∫ φ : ℝ in 0..2*π, f (latlon θ φ) := by
  have h : Set.EqOn (fun g : C(Sphere2,ℝ) => ∫ y, g y ∂area) spherical restrictions := by
    rintro _ ⟨p, rfl⟩
    exact integral_area_latlon (t := p.totalDegree) ⟨p, le_rfl, rfl⟩
  exact h.closure continuous_integral_area continuous_spherical
    (ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints
      restrictions separates (⟨f,hf⟩ : C(Sphere2,ℝ)))

theorem normalized_measure_formula {f : Sphere2 → ℝ} (hf : Continuous f) :
    (∫ y, f y ∂normalizedArea) =
      (1 / (4 * π)) * ∫ θ : ℝ in 0..π, sin θ * ∫ φ : ℝ in 0..2*π, f (latlon θ φ) := by
  rw [integral_normalizedArea, surface_measure_formula hf]

end SphericalDesigns

