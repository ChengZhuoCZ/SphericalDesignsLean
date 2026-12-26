import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

open Real Finset
open scoped BigOperators
namespace SphericalDesigns.Grid

/-- Polynomial-free telescoping sine progression; no denominator or
non-resonance assumption is needed for this identity. -/
theorem sine_sum_mul (n : ℕ) (v : ℝ) :
    2 * sin (v/2) * (∑ j ∈ range n, sin (v*((j:ℝ)+3/4))) =
    cos (v/4) - cos (v*((n:ℝ)+1/4)) := by
  induction n with
  | zero => simp [div_eq_mul_inv]
  | succ n ih =>
    rw [sum_range_succ,mul_add,ih]
    push_cast
    have ha : v*((n:ℝ)+1/4) = v*(n+3/4) - v/2 := by ring
    have hb : v*((n:ℝ)+1+1/4) = v*(n+3/4) + v/2 := by ring
    rw [ha,hb,cos_sub,cos_add]
    ring

/-- Main page 6, with the non-resonance hypotheses actually required by
the geometric sum. The frequency matching equation is written without
division. This version includes negative frequencies. -/
theorem sine_sum_nonresonant (n : ℕ) (m : ℤ) (v : ℝ)
    (phase : v*((n:ℝ)+1/2)=(m:ℝ)*π) (hs : sin (v/4) ≠ 0) (hc : cos (v/4) ≠ 0) :
    (∑ j ∈ range n, sin (v*((j:ℝ)+3/4))) = (1-(-1:ℝ)^m)/(4*sin (v/4)) := by
  have hi := sine_sum_mul n v
  have hh : v*((n:ℝ)+1/4) = m*π - v/4 := by linarith [phase]
  rw [hh, cos_int_mul_pi_sub, show v/2=2*(v/4) by ring, sin_two_mul] at hi
  apply (eq_div_iff (mul_ne_zero (by norm_num) hs)).mpr
  apply (mul_left_inj' hc).mp
  linear_combination hi

/-- Actual band used in deriving the mass and the k±1 moment formulas. -/
theorem sine_sum_in_band (n : ℕ) (m : ℤ) (v : ℝ)
    (phase : v*((n:ℝ)+1/2)=(m:ℝ)*π) (hm : m ≠ 0)
    (band : |v| < 2*π) :
    (∑ j ∈ range n, sin (v*((j:ℝ)+3/4))) = (1-(-1:ℝ)^m)/(4*sin (v/4)) := by
  have vp : v ≠ 0 := by
    intro hv; rw [hv,zero_mul] at phase
    have := (mul_eq_zero.mp phase.symm).resolve_right Real.pi_ne_zero
    exact hm (by exact_mod_cast this)
  obtain ⟨bl,bu⟩ := abs_lt.mp band
  have hp := Real.pi_pos
  apply sine_sum_nonresonant n m v phase
  · rcases lt_or_gt_of_ne vp with h|h
    · exact ne_of_lt <| sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)
    · exact ne_of_gt <| sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  · exact ne_of_gt <| cos_pos_of_mem_Ioo ⟨by linarith,by linarith⟩

/-- At the omitted geometric-series pole v=2π the source's right side is
defined but the purported equality is false. In fact the sum is exactly -n. -/
theorem sine_sum_resonance (n : ℕ) :
    (∑ j ∈ range n, sin ((2*π)*((j:ℝ)+3/4))) = -(n:ℝ) := by
  have step (j : ℕ) : sin ((2*π)*((j:ℝ)+3/4)) = -1 := by
    rw [show (2*π)*((j:ℝ)+3/4)=(π+π/2)+j*(2*π) by ring,
      sin_add_nat_mul_two_pi,sin_add]
    simp
  simp [step]

theorem resonant_rhs (n : ℕ) :
    (1-(-1:ℝ)^(2*n+1))/(4*sin ((2*π)/4))=1/2 := by
  rw [show (2*π)/4=π/2 by ring, sin_pi_div_two, pow_succ, pow_mul]
  norm_num

/-- The nominal ring masses 2 L² sin (v/4) sin (v(j+3/4)) sum exactly to L²
for v=2π/(2n+1) in the constructive range n>0. -/
theorem nominal_mass (n : ℕ) (hn : 0<n) (L : ℝ) :
    let v := 2*π/(2*n+1)
    (∑ j ∈ range n, 2*L^2*sin (v/4)*sin (v*((j:ℝ)+3/4))) = L^2 := by
  dsimp only
  let v : ℝ := 2*π/(2*n+1)
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hd : (0:ℝ)<2*n+1 := by positivity
  have hv : 0 < v := by dsimp [v]; positivity
  have hb : v < 2*π := by
    dsimp [v]; apply (div_lt_iff₀ hd).mpr
    nlinarith only [mul_pos hn' pi_pos]
  have hp : v*((n:ℝ)+1/2)=(1:ℤ)*π := by
    dsimp [v]; push_cast; field_simp
  have hz := sine_sum_in_band n 1 v hp (by decide) (by simpa [abs_of_pos hv] using hb)
  change (∑ j ∈ range n, 2*L^2*sin (v/4)*sin (v*((j:ℝ)+3/4))) = L^2
  rw [← mul_sum,hz]
  have hs : 0 < sin (v/4) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [pi_pos])
  norm_num
  field_simp
  ring

end SphericalDesigns.Grid
