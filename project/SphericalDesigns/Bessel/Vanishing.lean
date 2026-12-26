import SphericalDesigns.Bessel.Origin
import SphericalDesigns.Bessel.Basis

/-! All Legendre coefficients of parity m and degree below m vanish
when the physical order is m+1. The proof uses the actual smooth
derivatives at a pole and the three-term polynomial recurrence. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier
noncomputable section
set_option maxHeartbeats 850000

variable {m k L n j p : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {s : Bool}
    {A : ℕ → ℝ} {d : ℝ}

lemma Spectrum.zero_power (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (small : p < m) (par : sineParity (m+p) = false) :
    moment (gap L n) L A (fun z => z^p) = 0 := by
  have e : test m p 0 = fun z => z^p := by
    funext z
    simp [test,MeridianFourier.wave,par]
  rw [←e]
  exact h.zero_jet g small

lemma step_moment (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (p j : ℕ) :
    ((j:ℝ)+2)*moment d L A (fun z => z^p*P (j+2) z) =
    (2*j+3)*moment d L A (fun z => z^(p+1)*P (j+1) z) -
    (j+1)*moment d L A (fun z => z^p*P j z) := by
  rw [←moment_mul,←moment_mul,←moment_mul,←moment_sub (by fun_prop) (by fun_prop)]
  apply congrArg (moment d L A)
  funext z
  rw [pow_succ]
  linarith only [congrArg (fun t => z^p*t) (recurrence j z)]

lemma Spectrum.zero_mixed (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (small : p+j < m) (par : sineParity (m+(p+j)) = false) :
    moment (gap L n) L A (fun z => z^p*P j z) = 0 := by
  induction j using Nat.twoStepInduction generalizing p with
  | zero => simpa only [P_zero,mul_one] using h.zero_power g small par
  | one => simpa only [pow_succ,P_one] using h.zero_power g small par
  | more j u w =>
    apply mul_left_cancel₀ (by positivity : (j:ℝ)+2 ≠ 0)
    have e : sineParity (m+(p+j)) = false := by
      rw [show m+(p+(j+2)) = m+(p+j)+1+1 by omega,sineParity,sineParity,Bool.not_not] at par
      exact par
    have f : sineParity (m+(p+1+(j+1))) = false := by
      rw [show p+1+(j+1) = p+(j+2) by omega]
      exact par
    rw [step_moment,u (by omega) e,w (by omega) f]
    ring

def coefficient (d : ℝ) (L : ℕ) (A : ℕ → ℝ) (j : ℕ) : ℝ :=
  dim j * moment d L A (P j)

theorem Spectrum.zero_P (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (small : j < m) (par : sineParity j = sineParity m) :
    coefficient (gap L n) L A j = 0 := by
  have q : sineParity (m+(0+j)) = false := by
    rw [Nat.zero_add,parity_add,par]
    cases sineParity m <;> rfl
  have e := h.zero_mixed g (p:=0) (by omega : 0+j < m) q
  simp only [pow_zero,one_mul] at e
  rw [coefficient,e,mul_zero]

theorem Spectrum.compress (h : Spectrum m L n v s A) (g : Counts.Grid L n row)
    (N : ℕ) (f : ℕ → ℝ) :
    ∑ j ∈ orders m N, coefficient (gap L n) L A j * f j =
    ∑ j ∈ active m N, coefficient (gap L n) L A j * f j := by
  refine (sum_subset (filter_subset _ _) ?_).symm
  intro j hj no
  have lt : j < m := lt_of_not_ge fun e => no (mem_filter.mpr ⟨hj,e⟩)
  rw [h.zero_P g lt (mem_orders.mp hj).2,zero_mul]

end
end SphericalDesigns.Construction.Bessel
