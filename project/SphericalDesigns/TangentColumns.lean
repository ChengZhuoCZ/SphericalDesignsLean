import SphericalDesigns.WaveDerivative
open Polynomial
open scoped Polynomial
namespace SphericalDesigns.Polar
noncomputable section
def derivativeRatio (m k : ℕ) : ℝ := Real.sqrt (((k+1:ℝ)*(2*m+k+1)*(2*(m+k:ℝ)+3))/(2*(m+k:ℝ)+1))
lemma derivativeRatio_eq (m k : ℕ) :
    derivativeRatio m k*waveNorm m k=(2*(m:ℝ)+k+1)*waveNorm m (k+1) := by
  have hr : 0<derivativeRatio m k := by unfold derivativeRatio;positivity
  have hn := waveNorm_pos m k
  have hn' := waveNorm_pos m (k+1)
  apply (sq_eq_sq₀ (by positivity) (by positivity)).mp
  simp only [mul_pow,waveNorm_sq,Nat.cast_add,Nat.cast_one]
  rw [show 2*m+(k+1)=2*m+k+1 by omega,Nat.factorial_succ (2*m+k),Nat.factorial_succ k]
  unfold derivativeRatio;rw [Real.sq_sqrt (by positivity)]
  push_cast
  have one : (2*((m:ℝ)+k)+1)≠0 := by positivity
  have t : (2*(m:ℝ)+k+1)≠0 := by positivity
  have f : ((2*m+k).factorial:ℝ)≠0 := by positivity
  field_simp;ring

lemma rawD (m n : ℕ) (x : ℝ) : HasDerivAt (rawWave m n) (rawWave (m+1) n x) x := by
  simpa [rawWave,Function.iterate_succ_apply'] using (derivative^[m] (realLegendre n)).hasDerivAt x

lemma rawAngleD (m n : ℕ) (x : ℝ) :
    HasDerivAt (fun θ => rawWave m n (Real.cos θ)) (rawWave (m+1) n (Real.cos x)*(-Real.sin x)) x := by
  simpa [Function.comp_def] using (rawD m n _).comp x (Real.hasDerivAt_cos x)

lemma spow_diff (m : ℕ) (s : ℝ) : s*((m:ℝ)*s^(m-1)) = m*s^m := by
  cases m with
  | zero => simp
  | succ m => simp [pow_succ];ring

/-- The meridional column really is the derivative of the sphere wave in
theta, not just a finite recurrence carrying the same name. -/
theorem actual_meridian_column (m k : ℕ) (θ : ℝ) (hn : Real.sin θ≠0) :
    HasDerivAt (fun z => actualWave m (k+1) (Real.sin z) (Real.cos z))
      ((((m:ℝ)+k+1)*Real.cos θ*actualWave m (k+1) (Real.sin θ) (Real.cos θ) -
       derivativeRatio m k * actualWave m k (Real.sin θ) (Real.cos θ))/Real.sin θ) θ := by
  have hh := ((((Real.hasDerivAt_sin θ).pow m).const_mul (waveNorm m (k+1))).mul
    (rawAngleD m (m+(k+1)) θ))
  convert hh using 1
  apply (div_eq_iff hn).mpr
  simp only [actualWave,←Nat.add_assoc]
  have h := real_meridian (m+k) m (Real.cos θ)
  have trig : 1-(Real.cos θ)^2=(Real.sin θ)^2 := by linarith [Real.sin_sq_add_cos_sq θ]
  rw [trig] at h
  push_cast at h
  have er := derivativeRatio_eq m k
  have es := spow_diff m (Real.sin θ)
  simp only [Pi.pow_apply]
  linear_combination waveNorm m (k+1)*(Real.sin θ)^m*h -
    (Real.sin θ)^m*rawWave m (m+k) (Real.cos θ)*er -
    waveNorm m (k+1)*Real.cos θ*rawWave m (m+k+1) (Real.cos θ)*es

end
end SphericalDesigns.Polar
