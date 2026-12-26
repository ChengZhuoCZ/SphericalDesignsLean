import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

namespace SphereCert.Support
open Set

/-- f^(k)(0) for the two functions, as an executable pair of signed integers. -/
def trigSigns : ℕ → ℤ × ℤ
  | 0 => (0,1)
  | k+1 => ((trigSigns k).2, -(trigSigns k).1)

theorem trigSigns_correct (k : ℕ) :
    iteratedDeriv k Real.sin 0 = ((trigSigns k).1 : ℝ) ∧
    iteratedDeriv k Real.cos 0 = ((trigSigns k).2 : ℝ) := by
  induction k with
  | zero => simp [trigSigns]
  | succ n ih =>
    simp [trigSigns,Real.iteratedDeriv_add_one_sin,Real.iteratedDeriv_add_one_cos,ih.1,ih.2]

theorem trig_deriv_bound (k : ℕ) (x : ℝ) :
    |iteratedDeriv k Real.sin x| ≤ 1 ∧ |iteratedDeriv k Real.cos x| ≤ 1 := by
  induction k with
  | zero => simpa using And.intro (Real.abs_sin_le_one x) (Real.abs_cos_le_one x)
  | succ n ih =>
    simpa [Real.iteratedDeriv_add_one_sin,Real.iteratedDeriv_add_one_cos] using And.intro ih.2 ih.1

noncomputable def polyReal (c : ℕ → ℤ) (n : ℕ) (x : ℝ) : ℝ :=
    ∑ k ∈ Finset.range (n+1), (x^k / (k.factorial : ℝ)) * (c k : ℝ)

theorem sin_taylor_eq (n : ℕ) {x : ℝ} (hx : 0<x) :
   taylorWithinEval Real.sin n (Icc 0 x) 0 x = polyReal (fun k => (trigSigns k).1) n x := by
  rw [taylor_within_apply]; unfold polyReal
  apply Finset.sum_congr rfl; intro k hk
  rw [Real.iteratedDerivWithin_sin_Icc k hx ⟨le_rfl,hx.le⟩, (trigSigns_correct k).1]
  simp [div_eq_mul_inv,mul_comm]
theorem cos_taylor_eq (n : ℕ) {x : ℝ} (hx : 0<x) :
   taylorWithinEval Real.cos n (Icc 0 x) 0 x = polyReal (fun k => (trigSigns k).2) n x := by
  rw [taylor_within_apply]; unfold polyReal
  apply Finset.sum_congr rfl; intro k hk
  rw [Real.iteratedDerivWithin_cos_Icc k hx ⟨le_rfl,hx.le⟩, (trigSigns_correct k).2]
  simp [div_eq_mul_inv,mul_comm]

theorem trig_remainder {f : ℝ → ℝ} {n : ℕ} {x : ℝ} (hx : 0<x) (h4 : x≤4)
    (hf : ContDiffOn ℝ (n+1) f (Icc 0 x)) (hd : ∀ y:ℝ, |iteratedDeriv (n+1) f y|≤1) :
  |f x - taylorWithinEval f n (Icc 0 x) 0 x| ≤ 4^(n+1) / ((n+1).factorial : ℝ) := by
  obtain ⟨y,_,h⟩ := taylor_mean_remainder_lagrange_iteratedDeriv hx hf
  rw [h,sub_zero,abs_div,abs_mul,abs_of_nonneg (pow_nonneg hx.le _),
    abs_of_nonneg (by positivity : (0:ℝ)≤(n+1).factorial)]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact (mul_le_mul_of_nonneg_right (hd y) (pow_nonneg hx.le _)).trans
     (by simpa using (pow_le_pow_left₀ hx.le h4 (n+1)))

theorem dyadic_angles {A D : ℕ} (hA : 0<A) (hD : 0<D) (h : 50*A<157*D) :
    0<(A:ℝ)/D ∧ (A:ℝ)/D<4 ∧ (A:ℝ)/D<Real.pi := by
  have d : (0:ℝ)<D := by exact_mod_cast hD
  have a : (0:ℝ)<A := by exact_mod_cast hA
  have hh : (50:ℝ)*A<157*D := by exact_mod_cast h
  have u : (A:ℝ)/D < 3.14 := (div_lt_iff₀ d).2 (by linarith)
  exact ⟨div_pos a d, u.trans (by norm_num),u.trans Real.pi_gt_d2⟩

/-- If the integer cutoff test passes, both trigonometric remainders are at most one cell. -/
theorem sinCos_dyadic_error {n B : ℕ} {x : ℝ} (hx : 0<x) (h4 : x≤4)
    (hB : 0<B) (hcut : 4^(n+1)*B ≤ (n+1).factorial) :
    |Real.sin x - polyReal (fun k => (trigSigns k).1) n x| ≤ 1/(B:ℝ) ∧
    |Real.cos x - polyReal (fun k => (trigSigns k).2) n x| ≤ 1/(B:ℝ) := by
  have be : (0:ℝ)<B := by exact_mod_cast hB
  have fe : (0:ℝ)<(n+1).factorial := by exact_mod_cast Nat.factorial_pos _
  have cut : (4:ℝ)^(n+1)*B ≤ (n+1).factorial := by exact_mod_cast hcut
  have err : (4:ℝ)^(n+1)/(n+1).factorial ≤ 1/(B:ℝ) :=
    (div_le_div_iff₀ fe be).2 (by simpa using cut)
  rw [←sin_taylor_eq n hx,←cos_taylor_eq n hx]
  exact ⟨(trig_remainder hx h4 Real.contDiff_sin.contDiffOn (fun z => (trig_deriv_bound _ z).1)).trans err,
    (trig_remainder hx h4 Real.contDiff_cos.contDiffOn (fun z => (trig_deriv_bound _ z).2)).trans err⟩

#print axioms trigSigns_correct
#print axioms sinCos_dyadic_error
#print axioms dyadic_angles
end SphereCert.Support
