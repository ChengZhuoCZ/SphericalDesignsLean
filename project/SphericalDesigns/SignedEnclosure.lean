import SphericalDesigns.SignedGram

namespace SphericalDesigns.GramCertificate
open scoped BigOperators
variable {ι κ τ : Type*} [Fintype ι] [Fintype κ] [Fintype τ] [DecidableEq ι]
noncomputable section

/-- A signed-Gram coercivity certificate for the *true* enclosed sample
columns. Only Frobenius bounds of the dyadic centres and their error and exact
row residuals for the proposed factor are required. -/
theorem true_signed_gram_on_unit (w : κ → ℝ) (A E : κ → ι → ℝ)
    (K : ι → τ → ℝ) (c r U ε : ℝ)
    (hsgn : ∀ k, w k=1 ∨ w k= -1)
    (hU : 0 ≤ U) (hε : 0 ≤ ε)
    (hA : (∑ k, ∑ i, (A k i)^2) ≤ U^2)
    (hE : (∑ k, ∑ i, (E k i)^2) ≤ ε^2)
    (hrow : ∀ i, (∑ j, |signedGram w A i j - gram K i j - (if i=j then c else 0)|) ≤ r)
    (x : ι → ℝ) (hx : (∑ i,(x i)^2) = 1) :
    c-r-(2*U*ε+ε^2) ≤
      ∑ k, w k*(∑ i, (A k i+E k i)*x i)^2 := by
  have h₁ := signed_lower_of_residual _ (signedGram_symm w A) K c r hrow x
  rw [hx,mul_one,form_signedGram] at h₁
  have heu := square_evaluation A x
  have hee := square_evaluation E x
  rw [hx,mul_one] at heu hee
  have h₂ := signed_perturb w _ _ U ε hsgn hU hε (heu.trans hA) (hee.trans hE)
  simp only [add_mul,Finset.sum_add_distrib]
  exact le_trans (sub_le_sub_right h₁ _) h₂

/-- Entrywise closed error intervals give the Frobenius budget needed above;
no independence of the errors is required. -/
theorem frobenius_of_entrywise (E : κ → ι → ℝ) (η : ℝ) (hb : ∀ k i, |E k i| ≤ η) :
    (∑ k, ∑ i, (E k i)^2) ≤ Fintype.card κ * (Fintype.card ι * η^2) := by
  calc
    _ ≤ ∑ _k : κ, ∑ _i : ι, η^2 := by
      exact Finset.sum_le_sum fun k _ => Finset.sum_le_sum fun i _ => by
        simpa using pow_le_pow_left₀ (abs_nonneg (E k i)) (hb k i) 2
    _ = _ := by simp [nsmul_eq_mul]

end
end SphericalDesigns.GramCertificate
