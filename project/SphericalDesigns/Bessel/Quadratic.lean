import SphericalDesigns.Bessel.DerivativeGram

/-! From the truncated arc functional to a double finite sum with the
two exact integral matrices of page 24. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Transition Low
noncomputable section
set_option maxHeartbeats 1500000

abbrev Matrix := ℕ → ℕ → ℝ

def form (S : Finset ℕ) (a : ℕ → ℝ) (M : Matrix) :=
  ∑ i ∈ S, ∑ k ∈ S, a i*a k*M i k

def entry (m : ℕ) (T : ℝ) (i k : ℕ) :=
  I 1 i k (B*T)/B^2 + U i k (B*T)/(B^2*((m:ℝ)+1)^2)

def targetMatrix (r : Fin 4) (m : ℕ) (i k : ℕ) :=
  ((poleC r:ℝ)+(outerV r:ℝ))*entry m (τ (g1 r)) i k - (outerV r:ℝ)*entry m (τ (g2 r)) i k

def density (m i k : ℕ) (x : ℝ) := x * (basis m false i 0 x * basis m false k 0 x +
    basis m true i 0 x * basis m true k 0 x)

lemma basis_east (m i : ℕ) (x : ℝ) : basis m true i 0 x = jv i (B*x) := by
  rw [basis,if_pos rfl,K_zero,jv_B]

lemma basis_north (m i : ℕ) (x : ℝ) :
    basis m false i 0 x = radial' i (B*x)/((m:ℝ)+1) := by
  simp [basis,vertical,K_zero,radial',jv_B,dj_B,dJ]

lemma scaled (m i k : ℕ) (x : ℝ) :
    density m i k x = B⁻¹*fn 1 i k (B*x) +
      (B⁻¹/((m:ℝ)+1)^2)*dfn i k (B*x) := by
  simp only [density,basis_east,basis_north,fn,pow_one,dfn]
  have h := B_pos
  field_simp
  ring

@[fun_prop] lemma density_cont (m i k : ℕ) : Continuous (density m i k) := by
  rw [show density m i k = fun x => B⁻¹*fn 1 i k (B*x) +
    (B⁻¹/((m:ℝ)+1)^2)*dfn i k (B*x) from funext (scaled m i k)]
  fun_prop

theorem density_integral (m i k : ℕ) (T : ℝ) :
    (∫ x in (0:ℝ)..T, density m i k x) = entry m T i k := by
  have a : Continuous (fun x => B⁻¹*fn 1 i k (B*x)) := by fun_prop
  have u : Continuous (fun x => (B⁻¹/((m:ℝ)+1)^2)*dfn i k (B*x)) := by fun_prop
  simp_rw [scaled]
  rw [intervalIntegral.integral_add (a.intervalIntegrable ..) (u.intervalIntegrable ..),
    intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_mul_left _ B_pos.ne',
    intervalIntegral.integral_comp_mul_left _ B_pos.ne',mul_zero,
    derivative_gram,smul_eq_mul,smul_eq_mul,entry,I]
  rw [←div_div]
  ring

lemma density_sum (m N : ℕ) (a : ℕ → ℝ) (x : ℝ) :
    integrand m N a x = form (active m N) a (fun i k => density m i k x) := by
  simp only [integrand,expand,sq,sum_mul,mul_sum,mul_sum,←sum_add_distrib,form,density]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro k _
  ring

lemma form_integral (S : Finset ℕ) (a : ℕ → ℝ) (M : ℕ → ℕ → ℝ → ℝ)
    (h : ∀ i k, Continuous (M i k)) (T : ℝ) :
    (∫ x in (0:ℝ)..T, form S a (fun i k => M i k x)) =
    form S a (fun i k => ∫ x in (0:ℝ)..T, M i k x) := by
  have u (i k : ℕ) : Continuous (fun x => a i * a k * M i k x) :=
    continuous_const.mul (h i k)
  unfold form
  rw [intervalIntegral.integral_finset_sum (fun i _ =>
    (continuous_finset_sum S (fun k _ => u i k)).intervalIntegrable ..)]
  apply sum_congr rfl
  intro i _
  rw [intervalIntegral.integral_finset_sum (fun k _ => (u i k).intervalIntegrable ..)]
  exact sum_congr rfl fun k _ => intervalIntegral.integral_const_mul ..

theorem integral_form (m N : ℕ) (a : ℕ → ℝ) (T : ℝ) :
    integral m N a T = form (active m N) a (entry m T) := by
  unfold integral
  simp_rw [density_sum,form_integral _ _ _ (density_cont m),density_integral]

theorem target_form (r : Fin 4) (m : ℕ) (a : ℕ → ℝ) :
    target r m a = form (active m (degree r)) a (targetMatrix r m) := by
  simp only [target,integral_form,form,mul_sum,←sum_sub_distrib,targetMatrix]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro k _
  ring

end
end SphericalDesigns.Construction.Bessel
