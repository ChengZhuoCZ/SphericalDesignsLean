import SphericalDesigns.NormalizedWaves
import SphericalDesigns.TrueHarmonicTests
import SphericalDesigns.LatitudeOrbit
import SphericalDesigns.FixedPoint
import SphericalDesigns.Separation
open scoped BigOperators ComplexConjugate Polynomial
open Polynomial Set Metric
namespace SphericalDesigns.Polar
noncomputable section

lemma mode_xy (positive : Bool) (m k : ℕ) (p : Sphere2) :
    modeFun positive m k p = (if positive then plus p else minus p)^m *
      ((rawWave m (m+k) (coordinate 2 p):ℝ):ℂ) := by
  simp only [modeFun,ContinuousMap.mul_apply,ContinuousMap.pow_apply,eval_at_latitude,rawWave_complex]
  rw [associated,legD,Nat.add_comm k m];cases positive <;>rfl

lemma conjugate_plus (p : Sphere2) : conj (plus p) = minus p := by
  change conj (((coordinate 0 p:ℝ):ℂ)+Complex.I*((coordinate 1 p:ℝ):ℂ)) =
    ((coordinate 0 p:ℝ):ℂ)-Complex.I*((coordinate 1 p:ℝ):ℂ)
  simp [sub_eq_add_neg]

lemma conjugate_positive_mode (m k : ℕ) (p : Sphere2) :
    conj (modeFun true m k p) = modeFun false m k p := by
  simp [mode_xy,conjugate_plus]

/-- The paper stores the real and imaginary coordinates of this *one*
complex value at m>0; the sqrt(2) normalization is included. At order zero
it is real and has no spurious sine coordinate. -/
def modeScale (m k : ℕ) : ℝ := (if m=0 then 1 else Real.sqrt 2)*waveNorm m k /
      Real.sqrt (((m:ℝ)+k)*((m:ℝ)+k+1))
def measuredMode (m k : ℕ) (p : Sphere2) : ℂ := (modeScale m k:ℂ)*modeFun true m k p
def harmonicResidual {n : ℕ} (nodes : Fin n → Sphere2) (m k : ℕ) : ℂ :=
    ∑ i, measuredMode m k (nodes i)

lemma modeScale_pos {m k : ℕ} (h : 0<m+k) : 0< modeScale m k := by
  have hs : 0 < (m:ℝ)+k := by exact_mod_cast h
  unfold modeScale;split_ifs <;> have w:=waveNorm_pos m k <;> positivity

theorem exact_of_harmonicResidual {n t : ℕ} (hn : 0<n) (nodes : Fin n → Sphere2)
    (resid : ∀ m k, 0<m+k → m+k≤t → harmonicResidual nodes m k=0) : ExactTo t nodes := by
  apply exactTo_of_zero_sample_sums hn
  intro pos m k h ht
  have hsum := resid m k h ht
  simp only [harmonicResidual,measuredMode,←Finset.mul_sum] at hsum
  have hc : (modeScale m k:ℂ)≠0 := Complex.ofReal_ne_zero.mpr (modeScale_pos h).ne'
  have hr := (mul_eq_zero.mp hsum).resolve_left hc
  cases pos with
  | true => exact hr
  | false => simpa only [map_sum,conjugate_positive_mode,map_zero] using congrArg conj hr

/-- Genuine degree-by-degree Fourier residual of a single regular ring,
in the normalized coefficients used by the paper, allowing an arbitrary
initial phase and both zonal and nonzonal modes. -/
theorem harmonicResidual_ring (q : ℕ) (hq : q≠0) (m k : ℕ) (p : Sphere2) :
    harmonicResidual (fun j : Fin q => onRing q p j) m k =
      if q∣m then (q:ℂ)*measuredMode m k p else 0 := by
  simp only [harmonicResidual,measuredMode,←Finset.mul_sum,orbit_mode_sum q hq]
  split_ifs <;> ring

/-- Assemble the uniform method all the way to the actual Haar-normalized
design with the exact cardinality, not just a zero of an abstract F.
The separated geometric and quantitative analytic conditions are explicit.
Zonal moments are enforced by latitude; nonzonal moments by the common
right-inverse fixed point. Neither condition assumes existence of a design. -/
theorem uniform_from_bounds (t : ℕ) {P E F : Type*}
    [NormedAddCommGroup P] [NormedSpace ℝ P] [FiniteDimensional ℝ P]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (box : Set P) (ball : Set E) (hx : Convex ℝ box) (hy : Convex ℝ ball)
    (hkx : IsCompact box) (hky : IsCompact ball) (hnx : box.Nonempty) (hny : ball.Nonempty)
    (lat : P×E → P) (resid : P×E → F) (J : P → E →ₗ[ℝ] F) (R : P → F →ₗ[ℝ] E)
    (rinv : ∀ p∈box,∀ v,J p (R p v)=v)
    (latBox : ∀ z∈box×ˢball,lat z∈box)
    (motBall : ∀ z∈box×ˢball,-R z.1 (resid z-J z.1 z.2)∈ball)
    (cc : ContinuousOn (fun z:P×E => (lat z,-R z.1 (resid z-J z.1 z.2))) (box×ˢball))
    (base : P → Fin ((t+1)^2) → Sphere2) (node : P×E → Fin ((t+1)^2) → Sphere2)
    (r : ℝ) (sep : ∀ p∈box,∀ i j, i≠j → 2*r < dist (base p i) (base p j))
    (move : ∀ z∈box×ˢball,∀ i, dist (base z.1 i) (node z i) ≤ r)
    (zonal : ∀ z∈box×ˢball, lat z=z.1 → ∀ k, 0<k → k≤t →
        harmonicResidual (node z) 0 k=0)
    (row : ℕ → ℕ → F →ₗ[ℝ] ℂ)
    (nonzonal : ∀ z∈box×ˢball, ∀ m k, 0<m → m+k≤t →
        harmonicResidual (node z) m k=row m k (resid z)) :
    HasSquareDesign t := by
  obtain ⟨p,hp,u,hu,hl,hF⟩:=simultaneous_zero box ball hx hy hkx hky hnx hny lat resid J R
      rinv latBox motBall cc
  have hpu : (p,u)∈box×ˢball := ⟨hp,hu⟩
  refine ⟨node (p,u),injective_of_separated_motion _ _ r (sep p hp) (move (p,u) hpu),?_⟩
  apply exact_of_harmonicResidual (by positivity)
  intro m k hk htk
  by_cases hm : m=0
  · subst m;simp only [Nat.zero_add] at hk htk;exact zonal (p,u) hpu hl _ hk htk
  · rw [nonzonal (p,u) hpu m k (Nat.pos_of_ne_zero hm) htk,hF,map_zero]

end
end SphericalDesigns.Polar
