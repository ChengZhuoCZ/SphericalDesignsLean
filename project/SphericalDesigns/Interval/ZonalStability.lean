import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

namespace SphereCert.Support

noncomputable def zonalRotate (θ a:ℝ) (z:ℂ) : ℂ :=
  (⟨Real.cos θ,-Real.sin θ⟩:ℂ) * (⟨z.re,a*z.im⟩:ℂ)

theorem unitRotor_norm (θ:ℝ) : ‖(⟨Real.cos θ,-Real.sin θ⟩:ℂ)‖=1 := by
  have h := Complex.sq_norm (⟨Real.cos θ,-Real.sin θ⟩:ℂ)
  simp only [Complex.normSq_apply] at h
  nlinarith [Real.sin_sq_add_cos_sq θ, norm_nonneg (⟨Real.cos θ,-Real.sin θ⟩:ℂ)]

theorem zonalRotate_linear_sub (θ a:ℝ) (z w:ℂ) :
    zonalRotate θ a z - zonalRotate θ a w = zonalRotate θ a (z-w) := by
  unfold zonalRotate
  rw[←mul_sub]
  apply congrArg (fun z:ℂ => (⟨Real.cos θ,-Real.sin θ⟩:ℂ)*z)
  apply Complex.ext <;> simp [mul_sub]

theorem zonalRotate_contraction (θ a:ℝ) (ha : |a|≤1) (z:ℂ) : ‖zonalRotate θ a z‖≤‖z‖ := by
  rw [zonalRotate,norm_mul,unitRotor_norm,one_mul]
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
  dsimp
  have ia := mul_le_mul_of_nonneg_right ha (abs_nonneg z.im)
  have ib : |a*z.im|≤|z.im| := by simpa[abs_mul] using ia
  have ic : (a*z.im)^2≤z.im^2 := sq_le_sq.mpr ib
  nlinarith only [ic]

/-- A sequence of signed local perturbations does not undergo multiplicative
amplification in the zonal Legendre state (P_j,(cos θ P_j−P_{j−1})/sin θ).
At each step the Euclidean error grows by at most the new residual norm. -/
theorem zonal_cumulative {θ:ℝ} {a r:ℕ→ℝ} {v w:ℕ→ℂ} (ha:∀j,|a j|≤1)
    (vrec:∀j,v (j+1)=zonalRotate θ (a j) (v j))
    (res:∀j,‖w (j+1)-zonalRotate θ (a j) (w j)‖≤r j) (n:ℕ):
    ‖w n-v n‖≤‖w 0-v 0‖+∑j∈Finset.range n,r j := by
  induction n with
  | zero=>simp
  | succ n ih =>
    rw[Finset.sum_range_succ,vrec n,←add_assoc]
    calc
      _ = ‖(w (n+1)-zonalRotate θ (a n) (w n))+
          (zonalRotate θ (a n) (w n)-zonalRotate θ (a n) (v n))‖ := by congr 1; abel
      _ ≤ _ := norm_add_le _ _
      _ ≤ _ := by
        rw[zonalRotate_linear_sub]
        exact add_le_add (res n) ((zonalRotate_contraction _ _ (ha n) _).trans ih) |>.trans_eq (add_comm _ _)

#print axioms zonalRotate_contraction
#print axioms zonal_cumulative
end SphereCert.Support
