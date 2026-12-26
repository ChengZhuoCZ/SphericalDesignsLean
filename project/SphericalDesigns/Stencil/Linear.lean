import SphericalDesigns.Stencil.Taylor

namespace SphericalDesigns.Construction.Stencil
open Real Latitude Kernel Characteristic BoxFFT
noncomputable section
set_option maxHeartbeats 1400000

lemma inner_inc (f g : Trig) (d : ℝ) (s : Bool) (x : ℝ) (l : Kind) :
    inner (inc f g d) s x l = inner f s x l + (d:ℂ)*inner g s x l := by
  cases l with
  | exterior c =>
    cases s <;> cases c <;> simp only [inner,outerTerm,outside,inc,reduceCtorEq,ite_false,ite_true]
    all_goals push_cast;ring
  | mass =>
    unfold inner rounding mixA mixB inc
    split_ifs <;> push_cast <;> ring
  | power k =>
    simp only [inner,order,inc]
    push_cast;ring
  | pulse =>
    simp only [inner,anchor,inc]
    push_cast;ring

lemma linear (f g : Trig) (d : ℝ) (s : Bool) (x : ℝ) (l : Kind) :
    reduced (inc f g d) s x l = reduced f s x l + (d:ℂ)*reduced g s x l := by
  unfold reduced
  split
  · exact inner_inc f g d s x .pulse
  simp only [Operator.blendF,inner_inc]
  ring

def flat (f : Trig) := ∀ s, ∀ t : ℝ, |t| ≤ 1 → |f s t| ≤ 1/10^13

lemma small_source {x : ℝ} (h : |x| ≤ 3/2) (k : Fin 15) :
    ‖Kernel.source k.val x‖ ≤ 300 := by
  simp only [Kernel.source,norm_neg,norm_pow,norm_mul,Complex.norm_I,one_mul,
    Complex.norm_real,Real.norm_eq_abs]
  exact (pow_le_pow_left₀ (abs_nonneg _) h _).trans
    ((pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 3/2) (show k.val ≤ 14 by omega)).trans (by norm_num))

lemma subsmall {a b : ℝ} {u v : ℂ} (s : Bool) (ha : |a| ≤ 1/10^13)
    (hb : |b| ≤ 1/10^13) (hu : ‖u‖ ≤ 300) (hv : ‖v‖ ≤ 300) :
    ‖basePref s * ((a:ℂ)*u-(b:ℂ)*v)‖ ≤ 6/10^11 := by
  have p : ‖basePref s‖ ≤ 1 := by cases s <;> norm_num [basePref,norm_div]
  rw [norm_mul]
  refine (mul_le_of_le_one_left (norm_nonneg _) p).trans ((norm_sub_le ..).trans ?_)
  rw [norm_mul,norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs]
  linarith only [mul_le_mul ha hu (norm_nonneg _) (by norm_num),
    mul_le_mul hb hv (norm_nonneg _) (by norm_num)]

lemma tau_cap (x : ℝ) : ‖tauFun x‖ ≤ 300 := by
  have u := tau_bound 0 0 x
  rw [tau_zero,sub_zero,pow_zero] at u
  exact u.trans (by norm_num)

lemma flat_anchor {f : Trig} (h : flat f) (s : Bool) {x : ℝ} (hx : |x/2| ≤ 1) :
    ‖anchor f s x‖ ≤ 6/10^11 := by
  have p : |window x| ≤ 1 := by
    unfold window
    rw [abs_of_nonneg (by positivity)]
    apply pow_le_one₀ (by positivity)
    exact max_le (by linarith only [sq_nonneg (x/D)]) zero_le_one
  have q : ‖(if s then -2*Complex.I else (1:ℂ))‖ ≤ 2 := by split <;> norm_num
  simp only [anchor,norm_mul,w_norm,Complex.norm_real,Real.norm_eq_abs,mul_one]
  refine (mul_le_of_le_one_left (by positivity) p).trans ?_
  exact (mul_le_mul q (h s _ hx) (abs_nonneg _) (by norm_num)).trans (by norm_num)

lemma small_inner {f : Trig} (h : flat f) (s : Bool) {x : ℝ} (b : -(1/2) ≤ x)
    (u : x ≤ 3/2) (l : Kind) : ‖inner f s x l‖ ≤ 6/10^11 := by
  have hx := h s (x/2) (by rw [abs_le];constructor <;> linarith)
  have hy := h s ((x-1)/2) (by rw [abs_le];constructor <;> linarith)
  have p (s : Bool) := h s (x-1/2) (by rw [abs_le];constructor <;> linarith)
  have q (s : Bool) := h s (1/2) (by norm_num)
  cases l with
  | power k =>
    exact subsmall s hx hy (small_source (by rw [abs_le];constructor <;> linarith) k)
      (small_source (by rw [abs_le];constructor <;> linarith) k)
  | exterior c =>
    have m : ‖parityI s c‖ = 1 := by unfold parityI;split <;> simp
    have n : ‖phiP x‖ = 1 := by
      rw [phiP,←Complex.ofReal_neg,Complex.norm_exp_ofReal_mul_I]
    simp only [inner,outerTerm,norm_mul,m,n,one_mul,Complex.norm_real,Real.norm_eq_abs]
    unfold outside
    split_ifs <;> rw [abs_le] <;> constructor <;>
      linarith only [(abs_le.mp (p true)).1,(abs_le.mp (p true)).2,(abs_le.mp (p false)).1,
        (abs_le.mp (p false)).2,(abs_le.mp (q false)).1,(abs_le.mp (q false)).2]
  | mass =>
    apply subsmall s _ _ (tau_cap _) (tau_cap _)
    · unfold mixA
      rw [abs_le];constructor <;> linarith only [(abs_le.mp (p s)).1,(abs_le.mp (p s)).2,
        (abs_le.mp (q s)).1,(abs_le.mp (q s)).2]
    · unfold mixB
      split <;> rw [abs_le] <;> constructor <;> linarith only [(abs_le.mp (p s)).1,(abs_le.mp (p s)).2,
        (abs_le.mp (q s)).1,(abs_le.mp (q s)).2]
  | pulse => exact flat_anchor h s (by rw [abs_le];constructor <;> linarith)

end
end SphericalDesigns.Construction.Stencil
