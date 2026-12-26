import SphericalDesigns.Bessel.Magnitude

/-! Exact Taylor expansion in the local coordinate. Parametrizing by
[0,1] works for both signs and for zero displacements. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset Set Transition Low
noncomputable section
set_option maxHeartbeats 1200000

def b (p : ℕ) := B^p / (p.factorial:ℝ)
def terms (F : Jets) (n : ℕ) (a δ : ℝ) := ∑ p ∈ range n, b p * δ^p * F p a

variable {F : Jets} {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool}
    {A : ℕ → ℝ} {a δ z : ℝ}

lemma b_pos (p : ℕ) : 0 < b p := by
  have bp := B_pos
  unfold b
  positivity

def segment (F : Jets) (a δ : ℝ) (p : ℕ) (x : ℝ) := δ^p * F p (a+x*δ)

lemma Chain.segment (h : Chain F) (a δ : ℝ) : Chain (segment F a δ) := by
  intro p x
  have f := ((h p (a+x*δ)).comp x
    (((hasDerivAt_id' x).mul_const δ).const_add a)).const_mul (δ^p)
  convert f using 1
  rw [Bessel.segment,pow_succ]
  ring

lemma Chain.smooth (h : Chain F) (n : ℕ) : ContDiff ℝ n (F 0) := by
  apply contDiff_of_differentiable_iteratedDeriv (n:=(n:ℕ∞))
  intro p _
  rw [h.iterated]
  exact fun x => ((h p x).const_mul _).differentiableAt

theorem Chain.taylor (h : Chain F) (n : ℕ) (a δ : ℝ) :
    ∃ u ∈ Ioo (0:ℝ) 1, F 0 (a+δ) - terms F (n+1) a δ =
      b (n+1) * δ^(n+1) * F (n+1) (a+u*δ) := by
  let Q := Bessel.segment F a δ
  have c : Chain Q := h.segment a δ
  have e : taylorWithinEval (Q 0) n (Icc 0 1) 0 1 = terms F (n+1) a δ := by
    rw [taylor_within_apply,terms]
    apply sum_congr rfl
    intro p hp
    rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc (by norm_num : (0:ℝ)<1))
      (c.smooth p).contDiffAt ⟨le_rfl,zero_le_one⟩,c.iterated]
    simp only [Q,Bessel.segment,smul_eq_mul,zero_mul,add_zero,sub_zero,one_pow,b]
    ring
  have t : ContDiff ℝ ((n:WithTop ℕ∞)+1) (Q 0) := by simpa using c.smooth (n+1)
  obtain ⟨u,hu,r⟩ := taylor_mean_remainder_lagrange_iteratedDeriv zero_lt_one t.contDiffOn
  refine ⟨u,hu,?_⟩
  rw [e,c.iterated] at r
  simp only [Q,Bessel.segment,pow_zero,one_mul,sub_zero,one_pow,mul_one] at r
  rw [r,b]
  ring

lemma bound_rem (h : Chain F) (n : ℕ) (a : ℝ) {δ z M : ℝ} (dz : |δ| ≤ z)
    (p : 0 ≤ M) (u : ∀ x, |x-a| ≤ z → |F (n+1) x| ≤ M) :
    |F 0 (a+δ) - terms F (n+1) a δ| ≤ b (n+1)*z^(n+1)*M := by
  obtain ⟨x,hx,e⟩ := h.taylor n a δ
  have d : |a+x*δ-a| ≤ z := by
    rw [add_sub_cancel_left,abs_mul,abs_of_pos hx.1]
    exact (mul_le_of_le_one_left (abs_nonneg _) hx.2.le).trans dz
  rw [e,abs_mul,abs_mul,abs_pow,abs_of_pos (b_pos _)]
  exact mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) dz _)
    (b_pos _).le) (u _ d) (abs_nonneg _) (mul_nonneg (b_pos _).le
      (pow_nonneg ((abs_nonneg _).trans dz) _))

lemma monotone_mult (m p : ℕ) (e : Bool) {x X : ℝ} (h : |x| ≤ X) :
    multiplier m p x e ≤ multiplier m p X e := by
  cases e
  · exact div_le_div_of_nonneg_right (add_le_add_left
      (mul_le_mul_of_nonneg_left (h.trans (le_abs_self _)) B_pos.le) _) (by positivity : 0 ≤ (m:ℝ)+1)
  · exact le_rfl

theorem field_taylor (g : Counts.Grid L n row) (A : ℕ → ℝ) (m : ℕ) (e : Bool)
    (dz : |δ| ≤ z) (d1 : z ≤ 1) :
    |field L n m A e 0 (a+δ) - terms (field L n m A e) 15 a δ| ≤
      b 15 * z^15 * multiplier m 15 (|a|+1) e * √(size L n A) := by
  rw [mul_assoc _ (multiplier ..)]
  apply bound_rem (field_chain _ _ _ _ _) 14 a dz
    (mul_nonneg (multiplier_pos ..) (sqrt_nonneg _))
  intro x hx
  have w : |x| ≤ |a|+1 := by
    calc
      _ = |a+(x-a)| := by rw [add_sub_cancel]
      _ ≤ |a| + |x-a| := abs_add_le ..
      _ ≤ _ := add_le_add_left (hx.trans d1) _
  exact (field_le g _ _ _ _ _).trans (mul_le_mul_of_nonneg_right
    (monotone_mult _ _ _ w) (sqrt_nonneg _))

end
end SphericalDesigns.Construction.Bessel
