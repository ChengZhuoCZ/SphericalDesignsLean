import SphericalDesigns.Rotation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

open Metric
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

def latlon (θ φ : ℝ) : Sphere2 :=
  ⟨axes3 (Real.sin θ*Real.cos φ) (Real.sin θ*Real.sin φ) (Real.cos θ), by
    rw [mem_sphere_zero_iff_norm]
    apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
    rw [EuclideanSpace.norm_sq_eq,Fin.sum_univ_three]
    simp [Real.norm_eq_abs,mul_pow]
    linear_combination (Real.sin θ)^2*(Real.sin_sq_add_cos_sq φ)+Real.sin_sq_add_cos_sq θ⟩

lemma plus_latlon (θ φ:ℝ) : plus (latlon θ φ) = (Real.sin θ:ℂ)*Complex.exp ((φ:ℂ)*Complex.I) := by
  change ((Real.sin θ*Real.cos φ:ℝ):ℂ)+Complex.I*((Real.sin θ*Real.sin φ:ℝ):ℂ)=_
  rw [Complex.exp_mul_I]
  push_cast;ring

lemma chordSqDot (θ φ η ψ:ℝ) :
    dist (latlon θ φ) (latlon η ψ)^2 =
       2-2*(Real.cos θ*Real.cos η+Real.sin θ*Real.sin η*Real.cos (φ-ψ)) := by
  change dist (latlon θ φ).val (latlon η ψ).val ^ 2 = _
  rw [dist_eq_norm,EuclideanSpace.norm_sq_eq,Fin.sum_univ_three,Real.cos_sub]
  simp [latlon,Real.norm_eq_abs]
  linear_combination (Real.sin θ)^2*(Real.sin_sq_add_cos_sq φ)+
    (Real.sin η)^2*(Real.sin_sq_add_cos_sq ψ)+Real.sin_sq_add_cos_sq θ+Real.sin_sq_add_cos_sq η

lemma cosDoubleHalf (x:ℝ) : Real.cos x = 1-2*Real.sin (x/2)^2 := by
  have h:=Real.cos_two_mul (x/2)
  rw [show 2*(x/2)=x by ring] at h
  linarith [Real.sin_sq_add_cos_sq (x/2)]

/-- Actual squared Euclidean separation of two spherical nodes, with a sum of
nonnegative latitude/longitude contributions whenever their latitudes lie in [0,π]. -/
theorem chordSqSplit (θ φ η ψ:ℝ) :
    dist (latlon θ φ) (latlon η ψ)^2 = 4*Real.sin ((θ-η)/2)^2+
         4*Real.sin θ*Real.sin η*Real.sin ((φ-ψ)/2)^2 := by
  rw [chordSqDot,cosDoubleHalf (φ-ψ)]
  have h:=Real.cos_sub θ η
  rw [cosDoubleHalf (θ-η)] at h
  linear_combination 2*h

theorem latitude_chord_lower {θ φ η ψ:ℝ} (ht : θ∈Set.Icc 0 Real.pi)
    (he : η∈Set.Icc 0 Real.pi) :
    (2/Real.pi)*|θ-η| ≤ dist (latlon θ φ) (latlon η ψ) := by
  have h₁ := Real.sin_nonneg_of_nonneg_of_le_pi ht.1 ht.2
  have h₂ := Real.sin_nonneg_of_nonneg_of_le_pi he.1 he.2
  have htη : |(θ-η)/2|≤Real.pi/2 := by
    rw [abs_le];constructor <;> linarith [ht.1,ht.2,he.1,he.2]
  have h:=Real.mul_abs_le_abs_sin htη
  have ha := chordSqSplit θ φ η ψ
  have hl : 2*|Real.sin ((θ-η)/2)| ≤ dist (latlon θ φ) (latlon η ψ) := by
    apply (sq_le_sq₀ (by positivity) (dist_nonneg)).mp
    rw [mul_pow,sq_abs,ha];nlinarith [mul_nonneg (mul_nonneg h₁ h₂) (sq_nonneg (Real.sin ((φ-ψ)/2)))]
  rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)] at h
  linarith

end
end SphericalDesigns.Polar
