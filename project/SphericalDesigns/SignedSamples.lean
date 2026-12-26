import SphericalDesigns.Bounds

open scoped BigOperators RealInnerProductSpace
namespace SphericalDesigns

/-- Signed square comparison for Hilbert-valued samples. In particular this
covers both real and complex Fourier coefficients as real Hilbert spaces. -/
theorem signed_norm_add_sq {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (a e : H) (W ρ : ℝ) (hρ : 0 < ρ) :
    (W-ρ*|W|)*‖a‖^2 - (|W|/ρ-W)*‖e‖^2 ≤ W*‖a+e‖^2 := by
  rw [norm_add_sq_real]
  obtain ⟨hl,hu⟩ := abs_le.mp (abs_real_inner_le_norm a e)
  rcases le_or_gt 0 W with hw | hw
  · have hs := signed_square_lower ‖a‖ (-‖e‖) W ρ hρ
    calc _ ≤ W*(‖a‖ + (-‖e‖))^2 := by simpa using hs
         _ ≤ _ := mul_le_mul_of_nonneg_left (by nlinarith) hw
  · have hs := signed_square_lower ‖a‖ ‖e‖ W ρ hρ
    exact hs.trans (mul_le_mul_of_nonpos_left (by nlinarith) hw.le)

/-- Weighted Cauchy--Schwarz followed by Young at the *specific* 999:1
split used in the main paper's page 23 (and the correction on page 40). -/
theorem sampled_taylor_error_sq {ι : Type*} (s : Finset ι)
    (h d : ι → ℝ) (q g err : ℝ) (hh : ∀ i ∈ s, 0 ≤ h i)
    (herr : |err| ≤ (∑ i ∈ s, h i * |d i|) + q*g) :
    err^2 ≤ (∑ i ∈ s, h i)/0.999 * (∑ i ∈ s, h i*(d i)^2) +
             q^2/0.001*g^2 := by
  have hCS := Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul s (f:=h)
    (g:=fun i => h i*(d i)^2) (r:=fun i => h i*|d i|) hh
    (fun i hi => mul_nonneg (hh i hi) (sq_nonneg _))
    (fun i hi => by rw [mul_pow, sq_abs]; ring)
  have he := pow_le_pow_left₀ (abs_nonneg err) herr 2
  rw [sq_abs] at he
  let A := ∑ i ∈ s, h i * |d i|
  change A ^ 2 ≤ _ at hCS
  change err^2 ≤ (A + q * g)^2 at he
  calc
    err^2 ≤ (A + q*g)^2 := he
    _ ≤ A^2/0.999 + (q*g)^2/0.001 := by
      rw [← sub_nonneg]
      have hid : A^2 / 0.999 + (q*g)^2 / 0.001 - (A+q*g)^2 = (A-999*(q*g))^2/999 := by
        norm_num1; ring
      rw [hid]
      positivity
    _ ≤ _ := by
      have hc := div_le_div_of_nonneg_right hCS (by norm_num : (0:ℝ) ≤ 0.999)
      convert add_le_add_right hc ((q*g)^2/0.001) using 1 <;> ring

/-- The manuscript's signed sample lower bound, including its full
Taylor-coefficient budget (real or complex). The nonnegative penalty is
subtracted; changing that sign does not follow from this theorem. -/
theorem signed_taylor_sample_lower {H ι : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (s : Finset ι) (h d : ι → ℝ) (a e : H) (q g W ρ : ℝ)
    (hρ : 0 < ρ) (hρ₁ : ρ ≤ 1) (hh : ∀ i ∈ s, 0 ≤ h i)
    (herr : ‖e‖ ≤ (∑ i ∈ s, h i*|d i|) + q*g) :
    (W-ρ*|W|)*‖a‖^2 - (|W|/ρ-W)*
      ((∑ i ∈ s, h i)/0.999 * (∑ i ∈ s, h i*(d i)^2) +
             q^2/0.001*g^2) ≤ W*‖a+e‖^2 := by
  have B := sampled_taylor_error_sq s h d q g ‖e‖ hh (by simpa using herr)
  have hp : 0 ≤ |W|/ρ-W := by
    apply sub_nonneg.mpr
    exact (le_abs_self W).trans ((le_div_iff₀ hρ).mpr <| by
      nlinarith [mul_nonneg (abs_nonneg W) (sub_nonneg.mpr hρ₁)])
  exact (sub_le_sub_left (mul_le_mul_of_nonneg_left B hp) _).trans
    (signed_norm_add_sq a e W ρ hρ)

end SphericalDesigns
