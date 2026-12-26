import SphericalDesigns.Low.Overlap

/-! Combining the two instances of the polar estimate (7) with the
proved central and overlap bounds. The polar comparison is still an
explicit premise. The functions R are the reserves used on page 28. -/
namespace SphericalDesigns.Construction.Low
open Real Transition
noncomputable section
set_option maxHeartbeats 1200000

def modelError (i : Fin 4) : ℚ :=
  coeffErr i * (2 * cutoff i + 1) * inflation / piLo + 1/10^7

variable {L n m k : ℕ} {row : Fin 26} {a b : ℕ → ℝ} {R N : Bool → ℝ}

def ArcTest (L n : ℕ) (row : Fin 26) (a b : ℕ → ℝ) (m : ℕ) (v : Fin (k+1) → ℝ)
    (R N : Bool → ℝ) : Prop :=
  let i := index (m+1)
  (∀ s, modelTarget m L n v s i + R s - (modelError i:ℝ)*N s ≤ polar L n row a b m v s) ∧
  N false + N true ≤ 4*(inflation:ℝ)*allY L (energy m L v)

lemma nonnegative (i : Fin 4) : 0 ≤ (modelError i:ℝ) :=
  Rat.cast_nonneg.mpr (by fin_cases i <;> decide +kernel)

theorem to_score (g : Counts.Grid L n row) (large : 1000 ≤ L)
    (close : Close (index (m+1)) L n a b) (low : m+1 < 310) (top : m+1+k < L)
    (v : Fin (k+1) → ℝ) (arcTest : ArcTest L n row a b m v R N) :
    17/10000 * fullY L (energy m L v) + (R false + R true) ≤ score L n row a b m v := by
  let i := index (m+1)
  let f := energy m L v
  have lp : 0 < L := by omega
  obtain ⟨p,c,eq⟩ := splitY (energy_pos m L v) (energy_cont top v) lp i
  rw [←eq,←le_sub_iff_add_le]
  refine localized_to_global i p c (energy_split g.large top v) ?_
  have r := assigned g large low close top v
  have u := model_sum g large i top v
  obtain ⟨h,norm⟩ := arcTest
  have cap := mul_le_mul_of_nonneg_left norm (nonnegative i)
  have d : errorLedger i = 4*inflation*(modelError i) + 4*omegaV i*loss i := rfl
  rw [d]
  push_cast at u ⊢
  simp only [div_eq_mul_inv] at u ⊢
  linarith only [r,u,cap,h false,h true]

theorem to_square_sum (g : Counts.Grid L n row) (large : 1000 ≤ L)
    (close : Close (index (m+1)) L n a b) (low : m+1 < 310) (top : m+1+k < L)
    (v : Fin (k+1) → ℝ) (arcTest : ArcTest L n row a b m v R N) :
    17/10000*((L:ℝ)^2 * (2*∑ j, (v j)^2)) + (R false + R true) ≤ score L n row a b m v := by
  rw [←full_energy (by omega : 0 < L) m v]
  exact to_score g large close low top v arcTest

end
end SphericalDesigns.Construction.Low
