import SphericalDesigns.Transform.Rotation

namespace SphericalDesigns.Construction.Transform
open Real BoxFFT
noncomputable section
set_option maxHeartbeats 1400000

variable {k : ℤ} {r : Rot}

lemma prime (p : Pass k r) (h : |k| ≤ 128) : ‖step k - center r.a r.b‖ ≤ 6/10^18 := by
  apply (Complex.norm_le_abs_re_add_abs_im _).trans
  have q := phase_hold h
  exact (add_le_add (component p.1 q.1) (component p.2.1 q.2)).trans (by norm_num)

lemma residual_real {x a b y z : ℤ} (p : |10^19*x-(a*y+b*z)| ≤ 2^66) :
    |(x:ℝ)/10^19-(a/10^19*(y/10^19)+b/10^19*(z/10^19))| ≤ 1/10^18 := by
  have h : |(10:ℝ)^19*x-(a*y+b*z)| ≤ 2^66 := by exact_mod_cast p
  rw [abs_le] at h ⊢
  constructor <;> linarith only [h.1,h.2]

lemma advance (p : Pass k r) {j : ℕ} (h : j < 511) :
    ‖r.value j - center r.a r.b * r.value (j+1)‖ ≤ 2/10^18 := by
  have a := p.1.1
  have b := p.2.1.1
  have re := residual_real (residual a (by simpa using b : |-r.b| ≤ 2^64) p.2.2.2.2.1 h)
  have im := residual_real (residual a b p.2.2.2.2.2 h)
  rw [Int.cast_neg,neg_div,neg_mul,←sub_eq_add_neg] at re
  refine (Complex.norm_le_abs_re_add_abs_im _).trans ?_
  simp only [Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im,Rot.value,center]
  exact (add_le_add re im).trans (by norm_num)

lemma local_error (p : Pass k r) (q : |k| ≤ 128) {j : ℕ} (h : j < 511) :
    ‖r.value j-step k*r.value (j+1)‖ ≤ 3/10^17 := by
  refine (norm_sub_le_norm_sub_add_norm_sub _ (center r.a r.b * r.value (j+1)) _).trans ?_
  rw [← sub_mul,norm_mul,norm_sub_rev (center _ _)]
  linarith only [advance p h,mul_le_mul (prime p q) (value_lim r (j+1)) (norm_nonneg _) (by norm_num)]

def weight (r : Rot) (j : ℕ) := r.value (511-j)

theorem accuracy (p : Pass k r) (q : |k| ≤ 128) {j : ℕ} (h : j < 512) :
    ‖weight r j-step k^j‖ ≤ 2/10^14 := by
  have b : ‖weight r j-step k^j‖ ≤ (j:ℝ)*(3/10^17) := by
    induction j with
    | zero => simp [weight,initial p]
    | succ j ih =>
      have u : j < 511 := by omega
      have v : ‖weight r (j+1) - step k * weight r j‖ ≤ 3/10^17 := by
        have w := local_error p q (j:=511-(j+1)) (by omega)
        rw [show 511-(j+1)+1=511-j by omega] at w
        exact w
      rw [pow_succ']
      refine (norm_sub_le_norm_sub_add_norm_sub _ (step k*weight r j) _).trans ?_
      rw [← mul_sub,norm_mul,step_norm,one_mul]
      push_cast
      linarith only [v,ih (by omega)]
  have w : (j:ℝ) < 512 := by exact_mod_cast h
  linarith

end
end SphericalDesigns.Construction.Transform
