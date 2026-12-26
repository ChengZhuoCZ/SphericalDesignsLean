import SphericalDesigns.NormalizedWaves
open Polynomial
open scoped Polynomial
namespace SphericalDesigns.Polar
noncomputable section
lemma raiseJet (n d : ℕ) :
    jat (n+1) (d+1) = jat n (d+1)+((n:ℂ)+d+1)*jat n d := by
  have hu := jet_up n d
  have hs := jet_same n d
  have nen : 2*((d:ℂ)+1)≠0 := mul_ne_zero (by norm_num) (by exact_mod_cast Nat.succ_ne_zero d)
  apply mul_left_cancel₀ nen
  linear_combination hu-hs

lemma lowerJet (n d : ℕ) :
    jat n (d+1) = jat (n+1) (d+1)-((n:ℂ)+1-d)*jat (n+1) d := by
  have hd := jet_down n d
  have hs := jet_same (n+1) d
  push_cast at hs
  have nen : 2*((d:ℂ)+1)≠0 := mul_ne_zero (by norm_num) (by exact_mod_cast Nat.succ_ne_zero d)
  apply mul_left_cancel₀ nen
  linear_combination hd-hs

lemma raisePoly (n m : ℕ) :
    legD (m+1) (n+1) = X*legD (m+1) n + C ((n:ℂ)+m+1)*legD m n := by
  apply jet_ext
  intro k
  have addIt (p q : ℂ[X]) (j : ℕ) : derivative^[j] (p+q)=derivative^[j] p+derivative^[j] q := by
    induction j with
    | zero => rfl
    | succ j ih => simp only [Function.iterate_succ_apply',ih,derivative_add]
  rw [addIt,iterate_derivative_C_mul]
  simp only [eval_add,eval_mul,eval_C,eval_legD]
  cases k with
  | zero =>
    simp only [Function.iterate_zero_apply,eval_mul,eval_X,one_mul,Nat.add_zero]
    exact raiseJet n m
  | succ k =>
    rw [derivX_succ]
    simp only [eval_add,eval_mul,eval_C,eval_X,one_mul,eval_legD]
    have hh:=raiseJet n (m+k+1)
    rw [show m+1+(k+1)=m+k+1+1 by omega,show m+1+k=m+k+1 by omega,show m+(k+1)=m+k+1 by omega]
    push_cast at hh ⊢
    linear_combination hh

lemma lowerPoly (n m : ℕ) :
    legD (m+1) n = X*legD (m+1) (n+1) - C ((n:ℂ)+1-m)*legD m (n+1) := by
  apply jet_ext
  intro k
  rw [iterate_derivative_sub,iterate_derivative_C_mul]
  simp only [eval_sub,eval_mul,eval_C,eval_legD]
  cases k with
  | zero =>
    simp only [Function.iterate_zero_apply,eval_mul,eval_X,one_mul,Nat.add_zero]
    exact lowerJet n m
  | succ k =>
    rw [derivX_succ]
    simp only [eval_add,eval_mul,eval_C,eval_X,one_mul,eval_legD]
    have hh:=lowerJet n (m+k+1)
    rw [show m+1+(k+1)=m+k+1+1 by omega,show m+1+k=m+k+1 by omega,show m+(k+1)=m+k+1 by omega]
    push_cast at hh ⊢
    linear_combination hh

/-- Polynomial meridional-derivative identity before taking cos(theta).
No division by sin(theta) or coordinate singularity has been hidden. -/
theorem legendre_meridian (n m : ℕ) :
    (1-X^2)*legD (m+1) (n+1) = C ((m:ℂ)-(n+1))*X*legD m (n+1)+
       C ((n:ℂ)+1+m)*legD m n := by
  have a:=raisePoly n m
  have b:=lowerPoly n m
  simp only [map_add,map_sub,map_one] at a b ⊢
  linear_combination a + X*b

theorem real_meridian (n m : ℕ) (x : ℝ) :
    (1-x^2)*rawWave (m+1) (n+1) x =
      ((m:ℝ)-(n+1))*x*rawWave m (n+1) x+((n:ℝ)+1+m)*rawWave m n x := by
  have h := congrArg (fun P : ℂ[X] => P.eval (x:ℂ)) (legendre_meridian n m)
  simp only [eval_mul,eval_sub,eval_add,eval_pow,eval_C,eval_one,eval_X] at h
  apply Complex.ofReal_injective;push_cast
  rw [rawWave_complex,rawWave_complex,rawWave_complex];exact h

end
end SphericalDesigns.Polar
