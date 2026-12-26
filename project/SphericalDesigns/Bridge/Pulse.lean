import SphericalDesigns.Bridge.Kernels
import SphericalDesigns.LatitudeNullAction

/-! Exact compact endpoint pulse in the Fourier conventions of the bridge.
Here true denotes X, while the old anchor notation uses true for Y. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel Operator Characteristic Pulse
open BoxFFT.Conjugation
open Complex (I)
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1300000
variable {n L : ℕ} {i : Fin 26}

lemma positive_pulse (s : Bool) (a x : ℝ) :
    compactPulse s a x =
      (((max (1-(x/D)^2) 0)^12:ℝ):ℂ)*W (2*π*8) x *
        (if s then (Real.cos (a/2*x):ℂ) else -2*I*(Real.sin (a/2*x):ℂ)) := by
  unfold compactPulse
  split
  · next h =>
    have p : 0 ≤ 1-(x/D)^2 := by
      have b := h.1
      have u := h.2
      unfold D at b u ⊢
      nlinarith
    rw [max_eq_left p]
    rfl
  · next h =>
    have p : 1-(x/D)^2 ≤ 0 := by
      simp only [Set.mem_Ioc,not_and_or,not_lt,not_le] at h
      unfold D at h ⊢
      rcases h with h|h <;> nlinarith
    simp [max_eq_right p]

lemma compact_cont (s : Bool) (a : ℝ) : Continuous (compactPulse s a) := by
  rw [funext (positive_pulse s a)]
  cases s <;> simp only [W,if_true,Bool.false_eq_true,if_false] <;> fun_prop

lemma compact_hermitian (s : Bool) (a : ℝ) : Hermitian (compactPulse s a) := by
  intro x
  have e : W (2*π*8) (-x) = conj (W (2*π*8) x) := by
    rw [W,W,←Complex.exp_conj]
    congr 1
    simp only [map_mul,Complex.conj_ofReal,Complex.conj_I,Complex.ofReal_neg]
    ring
  rw [positive_pulse,positive_pulse,neg_div,neg_sq,e,mul_neg,Real.sin_neg,Real.cos_neg]
  cases s <;> simp only [if_true,if_false,Bool.false_eq_true,map_mul,Complex.conj_ofReal,
    map_neg,map_ofNat,Complex.conj_I,Complex.ofReal_neg] <;> ring

def pulseFn (a : ℝ) (s : Bool) (x : ℝ) :=
  compactPulse (!s) a x + compactPulse (!s) a (x-1)

lemma pulse_cont (a : ℝ) (s : Bool) : Continuous (pulseFn a s) :=
  (compact_cont _ _).add ((compact_cont _ _).comp (continuous_id.sub continuous_const))

lemma pulse_hermitian (a : ℝ) (s : Bool) : Hermitian (blendF (pulseFn a s)) := by
  apply blended
  intro x
  rw [pulseFn,pulseFn,show 1-x-1= -x by ring,show 1-x= -(x-1) by ring,
    compact_hermitian,compact_hermitian,map_add,add_comm]

lemma pulse_eq (a : ℝ) (s : Bool) {x : ℝ} (b : x ∈ Set.Icc (-(1/2):ℝ) (1/2)) :
    symbol (pulseFn a) x s = compactPulse (!s) a x := by
  have p : compactPulse (!s) a (x+1) = 0 := if_neg (fun h => by
    have h' := h.2
    unfold D at h'
    linarith only [b.1,h'])
  have m : compactPulse (!s) a (x-1) = 0 := if_neg (fun h => by
    have h' := h.1
    unfold D at h'
    linarith only [b.2,h'])
  unfold symbol blendF pulseFn
  rw [p,m,add_sub_cancel_right]
  push_cast
  ring

theorem pulse_coeff (a : ℝ) (s : Bool) (k : ℤ) :
    coeffs (pulseFn a) s k = anchorCoeff (!s) a k := by
  rw [← actual_compact]
  unfold coeffs physCoeff Operator.coeff Kernel.coef
  apply intervalIntegral.integral_congr
  intro x hx
  rw [Set.uIcc_of_le (by norm_num : -(1/2:ℝ) ≤ 1/2)] at hx
  exact congrArg (· * phase (-k) x) (pulse_eq a s hx)

end
end SphericalDesigns.Construction.Bridge
