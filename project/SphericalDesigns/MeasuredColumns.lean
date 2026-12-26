import SphericalDesigns.PolarGeometry
import SphericalDesigns.HarmonicResidual
import SphericalDesigns.Interval.TangentBoxes
import Mathlib.Analysis.Complex.RealDeriv

namespace SphericalDesigns.Polar
noncomputable section

def phase (m:ℕ) (φ:ℝ) : ℂ := Complex.exp ((m:ℂ)*φ*Complex.I)
def realModeNorm (m:ℕ) : ℝ := if m=0 then 1 else Real.sqrt 2

/-- Genuine spherical test on a concrete chart: e^(imφ) times the normalized
latitude wave, with the real-basis √2 preserved. -/
theorem measured_latlon (m k : ℕ) (θ φ : ℝ) :
    measuredMode m k (latlon θ φ) =
     ((realModeNorm m * radialCol m k θ : ℝ):ℂ) * phase m φ := by
  simp only [measuredMode,mode_xy,Bool.true_eq,↓reduceIte,plus_latlon,mul_pow,phase]
  rw [←Complex.exp_nat_mul (φ*Complex.I) m]
  change (modeScale m k:ℂ)*(((Real.sin θ:ℂ)^m*Complex.exp (m*(φ*Complex.I)))*
     (rawWave m (m+k) (Real.cos θ):ℂ)) = _
  rw [mul_assoc (m:ℂ) (φ:ℂ) Complex.I]
  unfold modeScale radialCol actualWave eigInv realModeNorm
  push_cast;ring

lemma phaseD (m:ℕ) (φ:ℝ) : HasDerivAt (phase m) (phase m φ*((m:ℂ)*Complex.I)) φ := by
  have h := ((((hasDerivAt_id φ).ofReal_comp.const_mul (m:ℂ)).mul_const Complex.I).cexp)
  simpa only [phase,id_eq,Complex.ofReal_one,mul_one] using h

lemma radialDiff (m k : ℕ) (θ:ℝ) : DifferentiableAt ℝ (radialCol m k) θ := by
  exact (((((Real.hasDerivAt_sin θ).pow m).const_mul (waveNorm m k)).mul
    (rawAngleD m (m+k) θ)).mul_const (eigInv m k)).differentiableAt

/-- Derivative in the actual coordinate θ, rather than a matrix generator
that only resembles it. -/
theorem measured_north (m k:ℕ) (θ φ:ℝ) :
  HasDerivAt (fun x => measuredMode m k (latlon x φ))
    (((realModeNorm m * northCol m k θ:ℝ):ℂ) * phase m φ) θ := by
  simp_rw [measured_latlon]
  exact ((((radialDiff m k θ).hasDerivAt.const_mul (realModeNorm m)).ofReal_comp).mul_const (phase m φ))

/-- d/dφ of the true complex residual, divided by sin θ to get unit eastward
arclength. Holds also for m=0 with zero east derivative. -/
theorem measured_east (m k:ℕ) (θ φ:ℝ) :
  (deriv (fun y => measuredMode m k (latlon θ y)) φ)/(Real.sin θ:ℂ) =
    ((realModeNorm m * eastCol m k θ:ℝ):ℂ)*Complex.I*phase m φ := by
  simp_rw [measured_latlon]
  rw [((phaseD m φ).const_mul _).deriv]
  unfold eastCol
  push_cast;ring

end
end SphericalDesigns.Polar
