import SphericalDesigns.Dense.Readout

/-! Actual evaluation of the adjoint before the length rescaling. -/
namespace SphericalDesigns.Dense
open Finset Real Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2100000
set_option maxRecDepth 8192
variable {t : ℕ}

lemma inner_rows (y z : Rows t) :
    ⟪y,z⟫ = ∑ m : Fin (t+1), ∑ k : {k // kept m k}, y ⟨m,k⟩ * z ⟨m,k⟩ := by
  rw [EuclideanSpace.inner_eq_star_dotProduct];unfold dotProduct
  simp only [Pi.star_apply,star_trivial,Fintype.sum_sigma]
  apply sum_congr rfl;intro m _
  apply sum_congr rfl;intro k _
  exact mul_comm _ _

lemma inner_channels (y z : Rows t) (f : ∀ m : Fin (t+1), Offset m → ℝ)
    (h : ∀ i : Modes t, z i = f i.1 i.2.val) :
    ⟪y,z⟫ = ∑ m, ∑ k, coefficients y m k * f m k := by
  rw [inner_rows]
  apply sum_congr rfl;intro m _
  rw [coeff_sum y m (fun k a => a*f m k) (by simp)]
  exact sum_congr rfl fun k _ => by rw [h]

def profile (y : Rows t) (θ : ℝ) (b : Bool) : Spectrum t := fun m =>
  if b then Nval m (Width m) (coefficients y m) θ else Eval m (Width m) (coefficients y m) θ

def evaluate (y : Rows t) (θ φ : ℝ) (b : Bool) := series b (profile y θ b) φ

lemma profile_zero (y : Rows t) (θ : ℝ) : profile y θ false 0=0 := by
  simp [profile,Eval]

lemma profile_sum (y : Rows t) (θ : ℝ) (b : Bool) (m : Fin (t+1)) :
    profile y θ b m = ∑ k : Offset m, coefficients y m k * vec m k θ b := by
  cases b
  · exact (channel_east ..).symm
  · rfl

theorem adjoint_value (y : Rows t) (θ φ : ℝ) (r : sin θ ≠ 0) (b : Bool) :
    ⟪y,cutRows t (trueLinear t (latlon θ φ) (dir θ φ b))⟫ = evaluate y θ φ b := by
  rw [inner_channels _ _ (fun m k => trig b m φ * vec m k θ b)
    (fun i => readout i θ φ r b),evaluate,series]
  apply sum_congr rfl;intro m _
  rw [profile_sum,mul_sum]
  exact sum_congr rfl fun _ _ => by ring

lemma Nval_flip {k : ℕ} {v : Fin (k+1) → ℝ} (u : evenBand k v) (m : ℕ) (θ : ℝ) :
    Nval m k v (π-θ) = -Nval m k v θ := by
  have s := (channel_north m k v (π-θ)).comp θ ((hasDerivAt_id' θ).const_sub π)
  change HasDerivAt (fun x => channel m k v (π-x)) (Nval m k v (π-θ)*(-1)) θ at s
  simp_rw [u.flip] at s
  have t : Nval m k v (π-θ)*(-1) = Nval m k v θ := s.unique (channel_north ..)
  linarith

lemma evaluate_flip (y : Rows t) (θ φ : ℝ) :
    evaluate y (π-θ) φ true = -evaluate y θ φ true ∧
    evaluate y (π-θ) φ false = evaluate y θ φ false := by
  simp only [evaluate,series,profile,if_true,Bool.false_eq_true,if_false,
    Nval_flip (even_coeff y _),Eval,(even_coeff y _).flip,sin_pi_sub,mul_neg,sum_neg_distrib]
  simp

lemma evaluate_zero (y : Rows t) (φ : ℝ) : evaluate y (π/2) φ true = 0 := by
  have w := (evaluate_flip y (π/2) φ).1
  rw [show π-π/2=π/2 by ring] at w
  linarith

lemma evaluate_other (y : Rows t) (θ : ℝ) {φ ψ : ℝ}
    (a : ∀ m : ℕ, cos (m*ψ)=cos (m*φ)) (b : ∀ m : ℕ, sin (m*ψ) = -sin (m*φ)) :
    evaluate y θ ψ true = evaluate y θ φ true ∧
    evaluate y θ ψ false = -evaluate y θ φ false := by
  simp only [evaluate,series,trig,if_true,Bool.false_eq_true,if_false,a,b,neg_neg,mul_neg,neg_mul,
    sum_neg_distrib]
  simp

end
end SphericalDesigns.Dense
