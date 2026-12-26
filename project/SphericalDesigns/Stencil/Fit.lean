import SphericalDesigns.Stencil.Linear

namespace SphericalDesigns.Construction.Stencil
open Real Latitude Kernel Bridge
noncomputable section
set_option maxHeartbeats 1100000

lemma blend_range (x : ℝ) : 0 ≤ Latitude.blend x ∧ Latitude.blend x ≤ 1 := by
  by_cases l : x ≤ -(1/20)
  · rw [blend_low l];norm_num
  by_cases u : 1/20 ≤ x
  · rw [blend_high u];norm_num
  have m : x ∈ Set.Icc (-(1/20):ℝ) (1/20) := ⟨by linarith, by linarith⟩
  rw [←w_blend m]
  exact w_range m

lemma small_reduced {f : Trig} (h : flat f) (s : Bool) {x : ℝ}
    (hx : x ∈ Set.Icc (-(1/2):ℝ) (1/2)) (l : Kind) :
    ‖reduced f s x l‖ ≤ 6/10^11 := by
  rcases hx with ⟨b,u⟩
  unfold reduced
  split
  · exact flat_anchor h s (by rw [abs_le];constructor <;>linarith)
  have p := small_inner h s b (by linarith) l
  have q := small_inner h s (x:=x+1) (by linarith) (by linarith) l
  convert blend_norm (blend_range x) p q using 2
  unfold Operator.blendF; push_cast;ring

def horner (d : ℝ) (v : ℕ → ℂ) :=
  v 0 + (d:ℂ)*(v 1+(d:ℂ)*(v 2+(d:ℂ)*v 3))

lemma fit (s : Bool) {a : ℝ} (h : |gap a| ≤ 11/10000)
    {x : ℝ} (hx : x ∈ Set.Icc (-(1/2):ℝ) (1/2)) (l : Kind) :
    ‖reduced (wave a) s x l - horner (gap a) (fun j => reduced (jet j) s x l)‖ ≤ 6/10^11 := by
  have m : flat (inc (wave a) (approx a) (-1)) := by
    intro b t ht
    simpa only [inc,neg_one_mul,sub_eq_add_neg] using accurate h b ht
  simpa only [linear,Complex.ofReal_neg,Complex.ofReal_one,neg_one_mul,sub_eq_add_neg,approx,horner]
    using small_reduced m s hx l

lemma factor_bound {a h : ℝ} (p : 0 < a) (u : a ≤ 106/100) (d : 1/2 < sin (a/2))
    (hp : 0 ≤ h) (hu : h ≤ 6) (l : Kind) : |factor a h l| ≤ 12 := by
  have t : 0 < sin (a/2) := by linarith
  cases l with
  | pulse => norm_num [factor]
  | exterior _ =>
    rw [factor,abs_of_pos (by positivity),div_le_iff₀ t];linarith
  | mass =>
    rw [factor,abs_of_nonneg (by positivity),div_le_iff₀ t];linarith
  | power k =>
    rw [factor,abs_of_pos (by positivity),div_le_iff₀ t]
    have q := (pow_le_pow_left₀ p.le u k.val).trans (pow_le_pow_right₀
      (by norm_num : (1:ℝ) ≤ 106/100) (show k.val ≤ 14 by omega))
    linarith only [q,d]

end
end SphericalDesigns.Construction.Stencil
