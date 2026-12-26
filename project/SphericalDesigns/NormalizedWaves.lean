import SphericalDesigns.LegendreContiguous
import SphericalDesigns.GeodesicKernel
import SphericalDesigns.Interval.WaveRecurrences
open Polynomial
open scoped Polynomial
namespace SphericalDesigns.Polar
noncomputable section
/-- Degrees are parametrized as l=m+k from the outset, so the factorials
have no hidden truncations. This is exactly sqrt((2l+1)(l-m)!/(l+m)!). -/
def waveNorm (m k : ℕ) : ℝ := Real.sqrt ((2*(m+k:ℝ)+1)*k.factorial/(2*m+k).factorial)
/-- The off-diagonal Jacobi coefficient a_(m+k+1) in the paper, using the
positive factorization of j²-m² and 4j²-1. -/
def waveOff (m k : ℕ) : ℝ := Real.sqrt (((k+1:ℝ)*(2*m+k+1))/
    ((2*(m+k:ℝ)+1)*(2*(m+k:ℝ)+3)))
lemma waveNorm_pos (m k : ℕ) : 0<waveNorm m k := by unfold waveNorm;positivity
lemma waveOff_pos (m k : ℕ) : 0<waveOff m k := by unfold waveOff;positivity
lemma waveNorm_sq (m k : ℕ) : (waveNorm m k)^2 =
    (2*(m+k:ℝ)+1)*k.factorial/(2*m+k).factorial := Real.sq_sqrt (by positivity)
lemma waveOff_sq (m k : ℕ) : (waveOff m k)^2 =
    ((k+1:ℝ)*(2*m+k+1))/((2*(m+k:ℝ)+1)*(2*(m+k:ℝ)+3)) := Real.sq_sqrt (by positivity)

lemma waveNorm_up (m k : ℕ) :
    waveOff m k * waveNorm m (k+1) = waveNorm m k*(k+1:ℝ)/(2*(m+k:ℝ)+1) := by
  have r := waveNorm_pos m k
  apply (sq_eq_sq₀ (mul_nonneg (waveOff_pos _ _).le (waveNorm_pos _ _).le) (by positivity)).mp
  simp only [mul_pow,div_pow,waveNorm_sq,waveOff_sq,Nat.cast_add,Nat.cast_one]
  rw [show 2*m+(k+1)=2*m+k+1 by omega,Nat.factorial_succ (2*m+k),Nat.factorial_succ k]
  push_cast
  have one : (2*((m:ℝ)+k)+1)≠0 := by positivity
  have three : (2*((m:ℝ)+k)+3)≠0 := by positivity
  have t : (2*(m:ℝ)+k+1)≠0 := by positivity
  have f : ((2*m+k).factorial:ℝ)≠0 := by positivity
  field_simp;ring

lemma waveNorm_dn (m k : ℕ) :
    waveOff m k * waveNorm m k = waveNorm m (k+1)*(2*(m:ℝ)+k+1)/(2*(m+k:ℝ)+3) := by
  have r := waveNorm_pos m (k+1)
  apply (sq_eq_sq₀ (mul_nonneg (waveOff_pos _ _).le (waveNorm_pos _ _).le) (by positivity)).mp
  simp only [mul_pow,div_pow,waveNorm_sq,waveOff_sq,Nat.cast_add,Nat.cast_one]
  rw [show 2*m+(k+1)=2*m+k+1 by omega,Nat.factorial_succ (2*m+k),Nat.factorial_succ k]
  push_cast
  have one : (2*((m:ℝ)+k)+1)≠0 := by positivity
  have three : (2*((m:ℝ)+k)+3)≠0 := by positivity
  have t : (2*(m:ℝ)+k+1)≠0 := by positivity
  have f : ((2*m+k).factorial:ℝ)≠0 := by positivity
  field_simp;ring

def rawWave (m n : ℕ) (x : ℝ) : ℝ := (derivative^[m] (realLegendre n)).eval x
lemma rawWave_complex (m n : ℕ) (x : ℝ) :
    ((rawWave m n x:ℝ):ℂ) = (legD m n).eval (x:ℂ) := by
  rw [legD,←map_realLegendre,iterate_derivative_map,eval_map]
  simpa [rawWave] using (eval₂_at_apply (p:=derivative^[m] (realLegendre n)) (f:=Complex.ofRealHom) x).symm

lemma raw_bonnet (m k : ℕ) (x : ℝ) :
    ((k:ℝ)+2)*rawWave m (m+k+2) x =
      (2*(m+k+1:ℝ)+1)*x*rawWave m (m+k+1) x - (2*(m:ℝ)+k+1)*rawWave m (m+k) x := by
  have h := congrArg (fun P : ℂ[X] => P.eval (x:ℂ)) (associated_bonnet (m+k) m)
  simp only [eval_mul,eval_C,eval_X,eval_sub] at h
  apply Complex.ofReal_injective
  push_cast
  rw [rawWave_complex,rawWave_complex,rawWave_complex]
  push_cast at h
  linear_combination h

/-- The normalized wave on the sphere, using the paper's own analytic
definition. No numerical recurrence is used to define the function. -/
def actualWave (m k : ℕ) (s x : ℝ) : ℝ := waveNorm m k * s^m * rawWave m (m+k) x

theorem actual_wave_jacobi (m k : ℕ) (s x : ℝ) :
    waveOff m (k+1)*actualWave m (k+2) s x =
      x*actualWave m (k+1) s x - waveOff m k*actualWave m k s x := by
  simp only [actualWave]
  have hu := waveNorm_up m (k+1)
  have hd := waveNorm_dn m k
  have e := raw_bonnet m k x
  simp only [Nat.cast_add,Nat.cast_one] at hu
  have same : (2*((m:ℝ)+(k+1))+1) = 2*((m:ℝ)+k)+3 := by ring
  rw [same] at hu
  have dn : 2*((m:ℝ)+k)+3 ≠ 0 := by positivity
  field_simp at hu hd
  apply (mul_right_cancel₀ dn)
  simp only [←Nat.add_assoc]
  linear_combination (s^m * rawWave m (m+k+2) x)*hu +
    (s^m * rawWave m (m+k) x)*hd + (s^m*waveNorm m (k+1))*e


theorem divided_jacobi (m k : ℕ) (s x : ℝ) :
    actualWave m (k+2) s x = (1/waveOff m (k+1))*x*actualWave m (k+1) s x -
      (waveOff m k/waveOff m (k+1))*actualWave m k s x := by
  have h := actual_wave_jacobi m k s x
  field_simp [(waveOff_pos m (k+1)).ne']
  linear_combination h

open SphereCert.Support in
/-- A true analytic-to-integer correctness bridge. No hypothesized
three-term recurrence: the functions enclosed here are the derivatives of
the actual normalized classical Legendre polynomial of the sphere. -/
theorem interval_encloses_actual_waves {scale:ℤ} (hscale : 0<scale) (m : ℕ) (s x : ℝ)
    (c b : ℕ → ZBox) (X U V : ZBox) (hx : X.Holds scale x)
    (hc : ∀ k, (c k).Holds scale (1/waveOff m (k+1)))
    (hb : ∀ k, (b k).Holds scale (waveOff m k / waveOff m (k+1)))
    (hU : U.Holds scale (actualWave m 0 s x))
    (hV : V.Holds scale (actualWave m 1 s x)) (k : ℕ) :
    ((evalWaves scale c b X U V k).1).Holds scale (actualWave m k s x) ∧
    ((evalWaves scale c b X U V k).2).Holds scale (actualWave m (k+1) s x) :=
  evalWaves_sound (u:=U) (v:=V) (f:=fun j => actualWave m j s x) hscale hc hb hx hU hV (fun j => divided_jacobi m j s x) k

end
end SphericalDesigns.Polar
