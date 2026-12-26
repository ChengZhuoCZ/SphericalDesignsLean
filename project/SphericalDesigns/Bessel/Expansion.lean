import SphericalDesigns.Bessel.Vanishing

/-! Finite Legendre synthesis and Bessel's inequality in the exact
normalization of page 21. The Legendre norm square is 2/(2j+1). -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 1050000

def series (S : Finset ℕ) (a : ℕ → ℝ) (z : ℝ) := ∑ j ∈ S, a j*P j z
def coeffNorm (S : Finset ℕ) (a : ℕ → ℝ) : ℝ := ∑ j ∈ S, a j^2 / dim j

variable {m k L n N j : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool}
    {A : ℕ → ℝ} {d : ℝ} {S : Finset ℕ} {f : ℝ → ℝ}

@[fun_prop] lemma series_cont (S : Finset ℕ) (a : ℕ → ℝ) : Continuous (series S a) :=
  continuous_finset_sum _ fun _ _ => continuous_const.mul (continuous_P _)

lemma coeffNorm_pos (S : Finset ℕ) (a : ℕ → ℝ) : 0 ≤ coeffNorm S a :=
  sum_nonneg fun _ _ => div_nonneg (sq_nonneg _) (dim_pos _).le

lemma parity_series (par : ∀ j ∈ S, sineParity j = sineParity m) (a : ℕ → ℝ)
    (z : ℝ) : series S a (-z) = sign m * series S a z := by
  rw [series,series,mul_sum]
  apply sum_congr rfl
  intro j h
  have e : sign j = sign m := by simp only [sign,par j h]
  rw [parity_P,e]
  ring

lemma symmetric (f g : ℝ → ℝ) : prod f g = prod g f := by
  unfold prod
  exact intervalIntegral.integral_congr fun _ _ => mul_comm ..

lemma series_prod (S : Finset ℕ) (a : ℕ → ℝ) (c : Continuous f) :
    prod (series S a) f = ∑ j ∈ S, a j * prod (P j) f := by
  unfold prod series
  simp only [sum_mul,mul_assoc]
  rw [intervalIntegral.integral_finset_sum]
  · exact sum_congr rfl fun j _ => intervalIntegral.integral_const_mul ..
  · intro j _
    exact (continuous_const.mul ((continuous_P j).mul c)).intervalIntegrable ..

lemma basis_prod (a : ℕ → ℝ) (h : j ∈ S) :
    prod (P j) (series S a) = a j * (2/dim j) := by
  rw [symmetric,series_prod S a (continuous_P _),sum_eq_single_of_mem j h,diagonal]
  intro l _ e
  rw [offDiagonal e,mul_zero]

lemma norm_synthesis (S : Finset ℕ) (a : ℕ → ℝ) :
    (∫ z in (-1:ℝ)..1, series S a z ^ 2) = 2*coeffNorm S a := by
  simp only [sq]
  change prod (series S a) (series S a) = _
  rw [series_prod S a (series_cont ..),coeffNorm,mul_sum]
  apply sum_congr rfl
  intro j h
  rw [basis_prod _ h]
  ring

lemma apply_series (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (S : Finset ℕ) (a : ℕ → ℝ) :
    moment d L A (series S a) = ∑ j ∈ S, a j * moment d L A (P j) := by
  rw [show series S a = (fun z => ∑ j ∈ S, (fun u => a j * P j u) z) from rfl,
    moment_sum S (fun j z => a j * P j z) (fun j => continuous_const.mul (continuous_P j))]
  exact sum_congr rfl fun _ _ => moment_mul .. 

lemma on_self (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (S : Finset ℕ) :
    moment d L A (series S (coefficient d L A)) = coeffNorm S (coefficient d L A) := by
  rw [apply_series,coeffNorm]
  apply sum_congr rfl
  intro j _
  have p := dim_pos j
  unfold coefficient
  field_simp

theorem bessel (lp : 0 < L) (dp : 0 < d) (size : (L:ℝ)*d ≤ 1)
    (A : ℕ → ℝ) (par : ∀ j ∈ S, sineParity j = sineParity m) :
    coeffNorm S (coefficient d L A) ≤ 2*budget d L A := by
  let a := coefficient d L A
  have r (z : ℝ) : series S a (-z) ^ 2 = series S a z ^ 2 := by
    rw [parity_series par,mul_pow,sign_sq,one_mul]
  have q := bound lp dp size A (series_cont S a) r
  rw [norm_synthesis,show moment d L A (series S a) = coeffNorm S a from on_self ..] at q
  rcases eq_or_lt_of_le (coeffNorm_pos S a) with zero|pos
  · rw [←zero]
    exact mul_nonneg (by norm_num) (budget_pos dp L A)
  · apply le_of_mul_le_mul_right _ pos
    linarith only [q]

def l2 (L n m N : ℕ) (A : ℕ → ℝ) : ℝ :=
  coeffNorm (active m N) (coefficient (gap L n) L A)

theorem l2_bound (g : Counts.Grid L n row) (m N : ℕ) (A : ℕ → ℝ) :
    π/B * l2 L n m N A ≤ size L n A := by
  have q := bessel (show 0 < L by have := g.large; omega) (gap_pos g) (gap_width g) A
    (S:=active m N) (m:=m) (fun j h => (mem_active.mp h).1.2)
  unfold l2 size
  refine (mul_le_mul_of_nonneg_left q (div_nonneg pi_pos.le B_pos.le)).trans_eq ?_
  ring

theorem square_bound (g : Counts.Grid L n row) (m N : ℕ) (A : ℕ → ℝ) :
    ∑ j ∈ active m N, coefficient (gap L n) L A j ^ 2 ≤
      dim N * B / π * size L n A := by
  have c := l2_bound g m N A
  let a := coefficient (gap L n) L A
  calc
    _ ≤ dim N * l2 L n m N A := by
      rw [l2,coeffNorm,mul_sum]
      apply sum_le_sum
      intro j h
      have p : (j:ℝ) ≤ N := by exact_mod_cast (mem_active.mp h).1.1
      have e : dim j ≤ dim N := by unfold dim; linarith only [p]
      have r := dim_pos j
      change a j ^ 2 ≤ dim N * (a j ^ 2 / dim j)
      rw [←mul_div_assoc,le_div_iff₀ r,mul_comm (a j ^ 2)]
      exact mul_le_mul_of_nonneg_right e (sq_nonneg _)
    _ ≤ _ := by
      have bp := B_pos
      have p := dim_pos N
      exact (show dim N * l2 L n m N A = dim N * B / π * (π/B * l2 L n m N A) by
        field_simp).le.trans (mul_le_mul_of_nonneg_left c (by positivity))

end
end SphericalDesigns.Construction.Bessel
