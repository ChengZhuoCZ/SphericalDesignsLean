import SphericalDesigns.WaveDerivative
open Polynomial
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section

lemma rawWave_past {n m : ℕ} (hle : n<m) (x : ℝ) : rawWave m n x=0 := by
  apply Complex.ofReal_injective;rw [rawWave_complex,legD,iterate_derivative_eq_zero]
  · simp
  · simpa [legendre_degree] using hle

lemma raw_diagonal_step (m : ℕ) (x : ℝ) :
    rawWave (m+1) (m+1) x = (2*(m:ℝ)+1)*rawWave m m x := by
  have h:=congrArg (fun P : ℂ[X] => P.eval (x:ℂ)) (raisePoly m m)
  simp only [eval_add,eval_mul,eval_X,eval_C] at h
  simp only [←rawWave_complex,rawWave_past (Nat.lt_succ_self m),Complex.ofReal_zero,mul_zero,zero_add] at h
  apply Complex.ofReal_injective
  push_cast
  linear_combination h

lemma raw_first_step (m : ℕ) (x : ℝ) :
    rawWave m (m+1) x = (2*(m:ℝ)+1)*x*rawWave m m x := by
  cases m with
  | zero =>
    apply Complex.ofReal_injective;push_cast
    simp only [rawWave_complex,legD,Function.iterate_zero_apply]
    norm_num [legendre,shiftedLegendre,Polynomial.eval_map,Polynomial.eval_comp,
      Finset.sum_range_succ]
    ring
  | succ n =>
    have h := congrArg (fun P : ℂ[X] => P.eval (x:ℂ)) (associated_bonnet n (n+1))
    simp only [eval_mul,eval_C,eval_X,eval_sub,←rawWave_complex,rawWave_past (Nat.lt_succ_self n),
      Complex.ofReal_zero,mul_zero,sub_zero] at h
    apply Complex.ofReal_injective
    push_cast at h ⊢;linear_combination h

def ds (m : ℕ) : ℝ := Real.sqrt ((2*(m:ℝ)+3)/(2*m+2))
lemma diag_norm_next (m : ℕ) :
    waveNorm (m+1) 0*(2*(m:ℝ)+1) = ds m * waveNorm m 0 := by
  have dsP : 0<ds m := by unfold ds;positivity
  have hm := waveNorm_pos (m+1) 0
  have hm' := waveNorm_pos m 0
  apply (sq_eq_sq₀ (by positivity) (by positivity)).mp
  simp only [mul_pow,waveNorm_sq,Nat.cast_zero,Nat.cast_add,Nat.cast_one,Nat.factorial_zero,
    Nat.add_zero,add_zero,mul_one,Nat.cast_one]
  rw [show 2*(m+1)=(2*m+1)+1 by omega,Nat.factorial_succ,Nat.factorial_succ (2*m)]
  unfold ds;rw [Real.sq_sqrt (by positivity)]
  push_cast
  have h₁ : 2*(m:ℝ)+1≠0 := by positivity
  have h₂ : 2*(m:ℝ)+1+1≠0 := by positivity
  have h₃ : 2*(m:ℝ)+2≠0 := by positivity
  have h₄ : ((2*m).factorial:ℝ)≠0 := by positivity
  field_simp;ring

/-- Analytic proof of the diagonal initial values used by the verifier, at
every real s,x (so in particular on the actual unit circle). -/
theorem actual_seed_diagonal (m : ℕ) (s x : ℝ) :
    actualWave m 0 s x = (∏ j ∈ Finset.range m, ds j)*s^m := by
  induction m with
  | zero =>
    have h: rawWave 0 0 x = 1 := by
      apply Complex.ofReal_injective;rw [rawWave_complex];simp [legD,legendre,shiftedLegendre]
    simp [actualWave,waveNorm,h]
  | succ m ih =>
    rw [Finset.prod_range_succ,pow_succ,←mul_assoc, mul_right_comm _ (ds m) (s^m)]
    rw [←ih]
    simp only [actualWave, Nat.add_zero,raw_diagonal_step,pow_succ]
    linear_combination (s^m*s*rawWave m m x)*diag_norm_next m

/-- Zero predecessor and one Jacobi step also hold at the singular end m,
without using division by an a_m=0 coefficient. -/
theorem actual_seed_next (m : ℕ) (s x : ℝ) :
    actualWave m 1 s x = x * actualWave m 0 s x / waveOff m 0 := by
  have hu := waveNorm_up m 0
  norm_num only [Nat.cast_zero,zero_add,add_zero,zero_add,mul_one,zero_add] at hu
  have dn : 2*(m:ℝ)+1 ≠ 0 := by positivity
  field_simp [dn] at hu
  apply (eq_div_iff (waveOff_pos m 0).ne').mpr
  simp only [actualWave,Nat.add_zero,raw_first_step]
  linear_combination (s^m*x*rawWave m m x)*hu

end
end SphericalDesigns.Polar
