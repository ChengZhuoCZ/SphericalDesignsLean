import SphericalDesigns.Bridge.Kernels
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-! Rounding as an exact cyclic source. No singular division by the
frequency is needed for the constant equation. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Complex (I)
noncomputable section
set_option maxHeartbeats 1800000
variable {n L : ℕ} {i : Fin 26} {k : ℤ}

lemma request_eq (g : Grid L n i) (hk : k.natAbs ≤ L-1) (f : ℝ → ℂ) :
    linFrequency (1/2) (k/L) (symbol (request (ratio L n) f) (rep n k) true)
      (symbol (request (ratio L n) f) (rep n k) false) = f (k/L) := by
  have p := params g
  rw [request_pair,request_pair]
  have e := every_alias p.2.2.1 (by linarith only [p.2.2.2]) (rep_mem n k) f _ (wanted g hk)
  dsimp only at e
  rw [freq_eq] at e
  exact e

lemma tau_delta (x : ℝ) : I*((2*π*x:ℝ):ℂ)*tauFun x = wave (2*π*x)-1 := by
  by_cases h : x = 0
  · simp [h,wave]
  let c : ℂ := ((2*π*x:ℝ):ℂ)*I
  have p : c ≠ 0 := by
    unfold c
    exact mul_ne_zero (Complex.ofReal_ne_zero.mpr (by positivity)) Complex.I_ne_zero
  have e : tauFun x = (Complex.exp c-1)/c := by
    calc
      _ = ∫ t in (0:ℝ)..1, Complex.exp (c*(t:ℂ)) := by
        unfold tauFun
        apply intervalIntegral.integral_congr
        intro t _
        apply congrArg Complex.exp
        unfold c
        push_cast
        ring
      _ = _ := by
        rw [integral_exp_mul_complex (c:=c) p]
        norm_num
  rw [e,mul_comm I,mul_div_cancel₀ _ p,wave,mul_comm I]

lemma mass_delta (lp : 0 < (L:ℝ)) (n : ℕ) (k : ℤ) (j : ℕ) :
    let u := (k:ℝ)/L
    ψ L n u j * (I*(u:ℂ)*massSource (ratio L n) (mesh L (2*n+1)) u) =
    (ψ L n u (j+1) - ψ L n u j)*(cos (u/2):ℂ) := by
  intro u
  have e : u/ratio L n = index n k := by
    unfold u ratio index
    field_simp
  have t : u*mesh L (2*n+1) = 2*π*index n k := by
    unfold u;linarith only [step_eq lp n k]
  have d : ψ L n u (j+1) = ψ L n u j * wave (2*π*index n k) := by
    rw [ψ,ψ,←wave_add,center_eq,center_eq,Nat.cast_add_one]
    congr 1
    linarith only [t]
  have q := tau_delta (index n k)
  rw [massSource,e,d,←t]
  rw [←t] at q
  rw [Complex.ofReal_mul] at q
  linear_combination ψ L n u j * (cos (u/2):ℂ) * q

def rounding (L n : ℕ) (i : Fin 26) : Fin n → ℝ := fun j => Counts.discrepancy L n i (j.val+1)
def correction (L n : ℕ) (i : Fin 26) : Whole n :=
  convolve n n (coeffs (massFn (ratio L n) (mesh L (2*n+1)))) (rounding L n i)

lemma by_parts (a r : ℕ → ℂ) (n : ℕ) (l : r 0 = 0) (u : r n = 0) :
    ∑ j ∈ range n, (a (j+1)-a j)*r (j+1) = ∑ j ∈ range n, a j*(r j-r (j+1)) := by
  have t := sum_range_sub (fun j => a j*r j) n
  simp only [u,l,mul_zero,sub_zero,sum_sub_distrib] at t
  simp only [sub_mul,mul_sub,sum_sub_distrib]
  rw [sub_eq_zero.mp t]

theorem full_correction (g : Grid L n i) (hk : k.natAbs ≤ L-1) :
    full L n k (correction L n i) =
      rest L n (k/L) (nominalMass L n) - rest L n (k/L) (fun j => mass L n i j) := by
  let u := (k:ℝ)/L
  let c := (cos (u/2):ℂ)
  let r := fun j => (Counts.discrepancy L n i j : ℂ)
  rw [correction,(mass_series g).convolve g.positive,massFn,request_eq g hk,
    rest,rest,←Complex.sub_re,←sum_sub_distrib]
  apply congrArg Complex.re
  have h := by_parts (fun j => ψ L n u j) r n
    (by simp [r,g.ends.1]) (by simp [r,g.ends.2])
  rw [←Fin.sum_univ_eq_sum_range,←Fin.sum_univ_eq_sum_range] at h
  refine Eq.trans ?_ (Eq.trans (congrArg (·*c) h) ?_)
  · dsimp only
    rw [sum_mul]
    apply sum_congr rfl
    intro j _
    rw [←mul_assoc,mass_delta g.positive]
    unfold c u r rounding
    ring
  · dsimp only
    rw [sum_mul]
    apply sum_congr rfl
    intro j _
    have p := delta_eq L n i j
    rw [←g.mass_cast j.isLt,Int.cast_natCast] at p
    have q : r j - r (j.val+1) = (nominalMass L n j:ℂ) - ((mass L n i j:ℝ):ℂ) := by
      unfold r;rw [← Complex.ofReal_sub,← Complex.ofReal_sub]
      exact congrArg Complex.ofReal (by linarith only [p])
    rw [q]
    unfold c u
    ring

end
end SphericalDesigns.Construction.Bridge

