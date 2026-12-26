import SphericalDesigns.Dual.Test

/-! The square-root of the reserve is a norm on the coefficient
space. Use the factor for the main product and its diagonal
allowance for the componentwise residual. -/
namespace SphericalDesigns.Construction.Dual
open Finset Arc Real
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 24576

def saved (L : Triangle.Columns) (d : Fin 6) :=
  reserve (indices d) (range L.length) (Triangle.K L (slot d))

def charge (b : ℕ) := ((b:ℝ)+2)/10^12

variable {d : Fin 6} {e : Bool} {i p Y b : ℕ} {L : Triangle.Columns}

lemma saved_pos (L : Triangle.Columns) (d : Fin 6) (a : ℕ → ℝ) :
    0 ≤ saved L d a := reserve_pos .. 

lemma coordinate (L : Triangle.Columns) (a : ℕ → ℝ) (hi : i ∈ indices d) :
    |a i| ≤ 4000 * √(saved L d a) := by
  have u : a i^2 ≤ ∑ j ∈ indices d, a j^2 := single_le_sum (f:=fun j => a j^2)
    (fun _ _ => sq_nonneg _) hi
  apply (sq_le_sq₀ (abs_nonneg _) (by positivity)).mp
  rw [sq_abs,mul_pow,sq_sqrt (saved_pos ..),saved,reserve]
  linarith only [u,sq_nonneg (a i),solution_pos (indices d) (range L.length)
    (Triangle.K L (slot d)) a]

lemma exact_estimate (a : ℕ → ℝ) (ok : check L d e p Y b = true) :
    |dot (indices d) a (applyK L d Y)| ≤ (b:ℝ)/10^12 * √(saved L d a) := by
  let t := fun q => dot (indices d) a (fun i => Triangle.K L (slot d) i q)
  have eq : dot (indices d) a (applyK L d Y) = ∑ q ∈ range L.length, realY Y q * t q := by
    simp only [t,dot,applyK,mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  have h : ∑ q ∈ range L.length, t q ^2 ≤ saved L d a :=
    le_add_of_nonneg_right (mul_nonneg (by norm_num) (sum_nonneg fun _ _ => sq_nonneg _))
  apply (sq_le_sq₀ (abs_nonneg _) (by positivity)).mp
  rw [sq_abs,mul_pow,sq_sqrt (saved_pos ..),eq]
  exact (sum_mul_sq_le_sq_mul_sq _ (realY Y) t).trans (mul_le_mul (norm_estimate ok) h
    (sum_nonneg fun _ _ => sq_nonneg _) (sq_nonneg _))

lemma correction (a : ℕ → ℝ) (h : L.length ≤ 1200) (hp : p ≤ 9)
    (ok : check L d e p Y b = true) :
    |dot (indices d) a (target d e p) - dot (indices d) a (applyK L d Y)| ≤
      2/10^12 * √(saved L d a) := by
  rw [dot,dot,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum
    (g:=fun _ => 4000*√(saved L d a)*(1/10^20)) ?_).trans ?_)
  · intro i hi
    rw [←mul_sub,abs_mul]
    exact mul_le_mul (coordinate L a hi) (residual_bound h hp ok hi) (abs_nonneg _)
      (by positivity)
  · rw [sum_const,nsmul_eq_mul]
    have c : ((indices d).card:ℝ) ≤ 2161 := by exact_mod_cast Triangle.card_bound 1 (slot d)
    refine (mul_le_mul_of_nonneg_right c (by positivity)).trans ?_
    linarith only [sqrt_nonneg (saved L d a)]

theorem Proof.bound {c : Costs} (z : Proof L d c) (a : ℕ → ℝ) (e : Bool) (hp : p ≤ 9) :
    |dot (indices d) a (target d e p)| ≤ charge (c e p) * √(saved L d a) := by
  obtain ⟨Y,hy⟩ := z.2 e ⟨p,by omega⟩
  have t := correction a z.1 hp hy
  have v := exact_estimate a hy
  have tr (x y : ℝ) : |x| ≤ |x-y|+|y| := by
    simpa only [sub_add_cancel] using abs_add_le (x-y) y
  exact (tr ..).trans ((add_le_add t v).trans_eq (by dsimp only [charge];ring))

end
end SphericalDesigns.Construction.Dual

