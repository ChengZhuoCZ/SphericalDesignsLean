import SphericalDesigns.GramCertificate

open scoped BigOperators
namespace SphericalDesigns.GramCertificate
noncomputable section
variable {ι κ τ : Type*} [Fintype ι] [Fintype κ] [Fintype τ]

/-- Coercivity from an arbitrary symmetric signed matrix H and a Gram witness
KKᵀ. The signed matrix H need not already be positive. -/
theorem signed_lower_of_residual [DecidableEq ι] (H : ι → ι → ℝ)
    (hsymm : ∀ i j,H i j=H j i) (K : ι → τ → ℝ) (c r : ℝ)
    (row : ∀ i, (∑ j, |H i j - gram K i j - if i=j then c else 0|) ≤ r)
    (x : ι → ℝ) : (c-r)*(∑ i,(x i)^2) ≤ form H x := by
  let M := fun i j => H i j - gram K i j - (if i=j then c else 0)
  have hsym i j : M i j=M j i := by
    dsimp [M]
    rw [hsymm i j,gram_symm K i j]
    by_cases hij : i=j <;> simp [hij,Ne.symm]
  have h := form_row_lower M r hsym row x
  have hd : form M x = form H x - form (gram K) x - c*(∑ i, (x i)^2) := by
    unfold form M
    simp only [sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    simp [sq, mul_assoc]
  rw [hd,form_gram] at h
  have hp : 0 ≤ ∑ k, (∑ i, K i k*x i)^2 := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  linarith only [h,hp]

def signedGram (w : κ → ℝ) (A : κ → ι → ℝ) (i j : ι) :=
  ∑ k, w k * A k i * A k j

theorem signedGram_symm (w : κ → ℝ) (A : κ → ι → ℝ) (i j : ι) :
    signedGram w A i j = signedGram w A j i := by
  unfold signedGram
  exact Finset.sum_congr rfl (fun k _ => by ring)

theorem form_signedGram (w : κ → ℝ) (A : κ → ι → ℝ) (x : ι → ℝ) :
    form (signedGram w A) x = ∑ k, w k*(∑ i, A k i*x i)^2 := by
  unfold form signedGram
  simp_rw [Finset.sum_mul]
  calc
    _ = ∑ i, ∑ k, ∑ j, w k*A k i * A k j * x i * x j :=
      Finset.sum_congr rfl (fun i _ => Finset.sum_comm)
    _ = ∑ k, ∑ i, ∑ j, w k*A k i * A k j * x i * x j := Finset.sum_comm
    _ = _ := ?_
  apply Finset.sum_congr rfl
  intro k _
  rw [sq, Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- Sharp universal perturbation allowance 2 U E + E² for a signed Gram,
where measured row samples v and errors e have Euclidean norm at most U,E.
Cauchy--Schwarz is applied to the absolute cross terms, not their signs. -/
theorem signed_perturb (w a e : κ → ℝ) (U E : ℝ)
    (sign : ∀ k, w k=1 ∨ w k= -1)
    (hu : 0 ≤ U) (he : 0 ≤ E)
    (av : (∑ k, (a k)^2) ≤ U^2) (ev : (∑ k, (e k)^2) ≤ E^2) :
    (∑ k, w k*(a k)^2)-(2*U*E+E^2) ≤ ∑ k, w k*(a k+e k)^2 := by
  have cross := Finset.sum_mul_sq_le_sq_mul_sq (s:=Finset.univ) (fun k => |a k|) (fun k => |e k|)
  simp only [sq_abs] at cross
  have b := mul_le_mul av ev (Finset.sum_nonneg (fun k _ => sq_nonneg _)) (sq_nonneg U)
  have hcross : (∑ k, |a k| * |e k|) ≤ U*E := by
    have hb : (∑ k, |a k| * |e k|)^2 ≤ (U*E)^2 := by rw [mul_pow];exact cross.trans b
    nlinarith only [hb, mul_nonneg hu he, Finset.sum_nonneg (s:=Finset.univ)
      (fun k _ => mul_nonneg (abs_nonneg (a k)) (abs_nonneg (e k)))]
  have hi (k : κ) : w k*(a k)^2-2*(|a k| * |e k|)-(e k)^2 ≤ w k*(a k+e k)^2 := by
    have hle := le_abs_self (a k*e k)
    have hge := neg_abs_le (a k*e k)
    rw [abs_mul] at hle hge
    rcases sign k with h|h <;> rw [h] <;> nlinarith only [hle,hge,sq_nonneg (e k)]
  have hh := Finset.sum_le_sum (s:=Finset.univ) (fun k _ => hi k)
  simp only [Finset.sum_sub_distrib, ← Finset.mul_sum] at hh
  linarith only [hh,hcross,ev]

/-- A row evaluation has squared norm ≤ Frobenius² times input norm². -/
theorem square_evaluation (A : κ → ι → ℝ) (x : ι → ℝ) :
    (∑ k, (∑ i, A k i*x i)^2) ≤ (∑ k, ∑ i, (A k i)^2)*(∑ i,(x i)^2) := by
  rw [Finset.sum_mul]
  exact Finset.sum_le_sum (fun k _ => Finset.sum_mul_sq_le_sq_mul_sq _ _ _)

end
end SphericalDesigns.GramCertificate
