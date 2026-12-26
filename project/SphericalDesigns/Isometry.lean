import SphericalDesigns.LowDegree

open Set MeasureTheory Metric
open scoped Pointwise
namespace SphericalDesigns
noncomputable section

/-- Restrict an arbitrary orthogonal linear transformation to the actual unit
sphere, not to a coordinate sphere equipped with an assumed invariant measure. -/
def sphereIso (Q : Ambient ≃ₗᵢ[ℝ] Ambient) : Sphere2 ≃ₜ Sphere2 where
  toFun p := ⟨Q p.val, mem_sphere_zero_iff_norm.mpr <| by
    rw [Q.norm_map]; exact mem_sphere_zero_iff_norm.mp p.property⟩
  invFun p := ⟨Q.symm p.val, mem_sphere_zero_iff_norm.mpr <| by
    rw [Q.symm.norm_map]; exact mem_sphere_zero_iff_norm.mp p.property⟩
  left_inv _ := Subtype.ext <| Q.symm_apply_apply _
  right_inv _ := Subtype.ext <| Q.apply_symm_apply _
  continuous_toFun := (Q.continuous.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := (Q.symm.continuous.comp continuous_subtype_val).subtype_mk _

lemma cone_preimage_iso (Q : Ambient ≃ₗᵢ[ℝ] Ambient) (s : Set Sphere2) :
    Ioo (0:ℝ) 1 • (Subtype.val '' (sphereIso Q ⁻¹' s)) =
      Q ⁻¹' (Ioo (0:ℝ) 1 • (Subtype.val '' s)) := by
  ext v
  constructor
  · rintro ⟨r,hr,_,⟨p,hp,rfl⟩,rfl⟩
    exact ⟨r,hr,Q p.val,⟨sphereIso Q p,hp,rfl⟩,(Q.map_smul r p.val).symm⟩
  · rintro ⟨r,hr,_,⟨p,hp,rfl⟩,hv⟩
    refine ⟨r,hr,Q.symm p.val,⟨(sphereIso Q).symm p,?_,rfl⟩,?_⟩
    · change sphereIso Q ((sphereIso Q).symm p) ∈ s
      simpa using hp
    · apply Q.injective
      rw [Q.map_smul,Q.apply_symm_apply]
      exact hv

lemma area_iso (Q : Ambient ≃ₗᵢ[ℝ] Ambient) : MeasurePreserving (sphereIso Q) area area := by
  refine ⟨(sphereIso Q).measurable, ?_⟩
  ext s hs
  rw [Measure.map_apply (sphereIso Q).measurable hs]
  unfold area
  rw [Measure.toSphere_apply' _ ((sphereIso Q).measurable hs), Measure.toSphere_apply' _ hs,
    cone_preimage_iso, Q.measurePreserving.measure_preimage_emb Q.toHomeomorph.measurableEmbedding]

lemma normalized_iso (Q : Ambient ≃ₗᵢ[ℝ] Ambient) :
    MeasurePreserving (sphereIso Q) normalizedArea normalizedArea := by
  refine ⟨(sphereIso Q).measurable, ?_⟩
  rw [normalizedArea, Measure.map_smul, (area_iso Q).map_eq]

def permIso (e : Equiv.Perm (Fin 3)) :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ e

lemma coordinate_perm (e : Equiv.Perm (Fin 3)) (j : Fin 3) (p : Sphere2) :
    coordinate j (sphereIso (permIso e) p) = coordinate (e.symm j) p := rfl

lemma second_eq (i j : Fin 3) :
    (∫ p, (coordinate i p)^2 ∂normalizedArea) = ∫ p, (coordinate j p)^2 ∂normalizedArea := by
  let e : Equiv.Perm (Fin 3) := Equiv.swap i j
  have h := (normalized_iso (permIso e)).integral_comp (sphereIso (permIso e)).measurableEmbedding
    (fun p => (coordinate i p)^2)
  simp_rw [coordinate_perm] at h
  simpa [e] using h.symm

theorem second_moment (i : Fin 3) : (∫ p, (coordinate i p)^2 ∂normalizedArea) = 1/3 := by
  have h := congrArg (fun (f : Sphere2 → ℝ) => ∫ p, f p ∂normalizedArea) (funext coords_sq)
  have it (j : Fin 3) : Integrable (fun p => (coordinate j p)^2) normalizedArea :=
    continuous_integrable ((coordinate j)^2)
  simp only [] at h
  have it01 : Integrable (fun p => (coordinate 0 p)^2 + (coordinate 1 p)^2) normalizedArea := (it 0).add (it 1)
  rw [integral_add it01 (it 2), integral_add (it 0) (it 1),
    second_eq 0 i, second_eq 1 i,second_eq 2 i,integral_const] at h
  simp only [measureReal_univ_eq_one, one_smul] at h
  linarith

end
end SphericalDesigns
