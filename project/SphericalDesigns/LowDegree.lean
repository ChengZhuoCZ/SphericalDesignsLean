import SphericalDesigns.Moments
import Mathlib.Analysis.Normed.Group.BallSphere

open Set MeasureTheory Metric
open scoped Pointwise BigOperators
namespace SphericalDesigns
noncomputable section

lemma cone_neg (s : Set Sphere2) :
    Ioo (0:ℝ) 1 • (Subtype.val '' ((Neg.neg : Sphere2 → Sphere2) ⁻¹' s)) =
      -(Ioo (0:ℝ) 1 • (Subtype.val '' s)) := by
  ext v
  change _ ↔ -v ∈ Ioo (0:ℝ) 1 • (Subtype.val '' s)
  constructor
  · rintro ⟨r,hr,_,⟨p,hp,rfl⟩,rfl⟩
    exact ⟨r,hr,-p.val,⟨-p,hp,rfl⟩,smul_neg _ _⟩
  · rintro ⟨r,hr,_,⟨p,hp,rfl⟩,hv⟩
    refine ⟨r,hr,-p.val,⟨-p,?_,rfl⟩,?_⟩
    · simpa using hp
    · simpa using congrArg Neg.neg hv

lemma area_neg_measurePreserving : MeasurePreserving (Neg.neg : Sphere2 → Sphere2) area area := by
  refine ⟨measurable_neg, ?_⟩
  ext s hs
  rw [Measure.map_apply measurable_neg hs]
  letI : (volume : Measure Ambient).IsNegInvariant :=
    ⟨(LinearIsometryEquiv.neg ℝ (E := Ambient)).measurePreserving.map_eq⟩
  unfold area
  rw [Measure.toSphere_apply' _ (measurable_neg hs), Measure.toSphere_apply' _ hs,
    cone_neg, Measure.measure_neg]

lemma normalized_neg : MeasurePreserving (Neg.neg : Sphere2 → Sphere2) normalizedArea normalizedArea :=
by
  refine ⟨measurable_neg, ?_⟩
  rw [normalizedArea, Measure.map_smul, area_neg_measurePreserving.map_eq]

lemma coord_integral_zero (j : Fin 3) : ∫ u, coordinate j u ∂normalizedArea = 0 := by
  have h := normalized_neg.integral_comp (MeasurableEquiv.neg Sphere2).measurableEmbedding (coordinate j)
  have hf (x : Sphere2) : coordinate j (-x) = -(coordinate j x) := rfl
  simp_rw [hf, integral_neg] at h
  linarith

def dir (i : Fin 3) : Sphere2 := ⟨EuclideanSpace.single i (1:ℝ), by
  rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_single, norm_one]⟩

def fourNodes : Fin 4 → Sphere2 := ![dir 0, -dir 0, dir 1, -dir 1]

lemma fourNodes_injective : Function.Injective fourNodes := by
  intro i j hij
  have hold := congrArg (fun x => coordinate 0 x + 2*coordinate 1 x) hij
  fin_cases i <;> fin_cases j <;> norm_num [fourNodes, dir,coordinate, EuclideanSpace.single_apply] at *

lemma fourNodes_coord (j : Fin 3) : deficit fourNodes (coordinate j) = 0 := by
  change (4:ℝ)⁻¹ * (∑ i : Fin 4, coordinate j (fourNodes i)) - _ = _
  rw [coord_integral_zero]
  simp [Fin.sum_univ_four, fourNodes, coordinate]

/-- Four pairwise distinct, explicitly given points form a spherical 1-design.
This base case does not invoke the Chen–Frommer–Lang computations. -/
theorem degree_one : HasSquareDesign 1 := by
  refine ⟨fourNodes, fourNodes_injective, exactTo_of_reduced fourNodes ?_⟩
  intro a b c ht hc
  obtain ha : a ≤ 1 := by omega
  obtain hb : b ≤ 1 := by omega
  interval_cases a <;> interval_cases b <;> interval_cases c <;> try omega
  all_goals simp only [mon, pow_zero, pow_one, one_mul, mul_one]
  all_goals first | exact fourNodes_coord _ | norm_num [deficit]

end
end SphericalDesigns
