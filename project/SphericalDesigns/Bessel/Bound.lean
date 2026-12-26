import SphericalDesigns.Bessel.Bands

/-! Dual norm of the frequency functional, with exactly the half weight
on the constant cosine mode. Squared parity suffices for this bound. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 950000

def budget (d : ℝ) (L : ℕ) (A : ℕ → ℝ) : ℝ :=
  (∑ j ∈ range L, γ j * A j^2) / (2*d)

variable {d : ℝ} {L : ℕ} {A : ℕ → ℝ} {f g : ℝ → ℝ}

lemma budget_pos (dp : 0 < d) (L : ℕ) (A : ℕ → ℝ) : 0 ≤ budget d L A :=
  div_nonneg (sum_nonneg fun j _ => mul_nonneg (gamma_pos j).le (sq_nonneg _)) (by positivity)

lemma bound (lp : 0 < L) (dp : 0 < d) (size : (L:ℝ)*d ≤ 1)
    (A : ℕ → ℝ) (c : Continuous f) (even : ∀ z, f (-z)^2 = f z^2) :
    moment d L A f ^ 2 ≤ budget d L A * ∫ z in (-1:ℝ)..1, f z ^ 2 := by
  let a := fun j => √(γ j)*A j
  let b := fun j => band d j f / (2*d) / √(γ j)
  let F := fun z => f z^2
  have ineq (j : ℕ) : b j ^ 2 ≤ band d j F / γ j / (2*d) := by
    have h := gamma_pos j
    have e := band_sq dp c j
    rw [show b j = band d j f/(2*d)/√(γ j) from rfl,div_pow,sq_sqrt h.le,div_pow]
    field_simp
    unfold F
    linarith only [e]
  have q := sum_mul_sq_le_sq_mul_sq (range L) a b
  have prod (j : ℕ) : a j * b j = A j*(band d j f/(2*d)) := by
    have h := sqrt_pos.mpr (gamma_pos j)
    dsimp only [a,b]
    field_simp
  have sq (j : ℕ) : (a j)^2 = γ j*A j^2 := by
    rw [show a j = √(γ j)*A j from rfl,mul_pow,sq_sqrt (gamma_pos j).le]
  simp only [prod,sq] at q
  have s := sum_le_sum (s:=range L) (fun j _ => ineq j)
  rw [← sum_div] at s
  have e := bands_le lp dp size (c.pow 2) even (fun z => sq_nonneg _)
  have p := s.trans (div_le_div_of_nonneg_right e (by positivity))
  refine q.trans ((mul_le_mul_of_nonneg_left p
    (sum_nonneg (fun j _ => mul_nonneg (gamma_pos j).le (sq_nonneg (A j))))).trans_eq ?_)
  unfold budget
  ring

lemma moment_add (c : Continuous f) (u : Continuous g) :
    moment d L A (fun z => f z + g z) = moment d L A f + moment d L A g := by
  unfold moment
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro j _
  unfold band
  rw [intervalIntegral.integral_add (c.intervalIntegrable ..) (u.intervalIntegrable ..)]
  ring

lemma moment_sub (c : Continuous f) (u : Continuous g) :
    moment d L A (fun z => f z - g z) = moment d L A f - moment d L A g := by
  unfold moment
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro j _
  unfold band
  rw [intervalIntegral.integral_sub (c.intervalIntegrable ..) (u.intervalIntegrable ..)]
  ring

lemma moment_mul (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (p : ℝ) (f : ℝ → ℝ) :
    moment d L A (fun z => p * f z) = p * moment d L A f := by
  unfold moment
  rw [mul_sum]
  apply sum_congr rfl
  intro j _
  unfold band
  rw [intervalIntegral.integral_const_mul]
  ring

lemma moment_sum {ι : Type} (s : Finset ι) (F : ι → ℝ → ℝ) (c : ∀ j, Continuous (F j)) :
    moment d L A (fun z => ∑ j ∈ s, F j z) = ∑ j ∈ s, moment d L A (F j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [moment,band]
  | @insert j s hj ih =>
    simp only [sum_insert hj]
    rw [moment_add (c _) (continuous_finset_sum _ (fun u _ => c u)),ih]

lemma budget_exact (lp : 0 < L) (b : Bool) (A : ℕ → ℝ) (z : b = true → A 0 = 0) (dp : 0 < d) :
    budget d L A = Low.allY L (fun y => profile b L L A y ^ 2) / (π * L * d) := by
  rw [budget,norm_sum lp b A z]
  have l : 0 < (L:ℝ) := by exact_mod_cast lp
  field_simp

end
end SphericalDesigns.Construction.Bessel
