import SphericalDesigns.Bridge.Rounding
import SphericalDesigns.Bridge.Extension
import SphericalDesigns.LatitudeKernelSummation

/-! Physical nonlinear correction. The infinite series in power degree
is controlled uniformly in the number of rings and in all box inputs. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude
open Complex (I)
noncomputable section
set_option maxHeartbeats 1600000
variable {L n : ℕ} {i : Fin 26} {k : ℤ} {X Y : ℕ → ℝ} {w : Motion.space L n i}

def piece (X Y : ℕ → ℝ) (w : Motion.space L n i) (b : ℕ) : Whole n :=
  convolve n n (coeffs (powerFn (ratio L n) b)) (fun j => source X Y w j (b+1))

lemma full_piece (g : Grid L n i) (hk : k.natAbs ≤ L-1)
    (X Y : ℕ → ℝ) (w : Motion.space L n i) (b : ℕ) :
    full L n k (piece X Y w b) =
      -(term L n (k/L) (b+1) (fun j => source X Y w j (b+1))).re := by
  rw [piece,(power_series g b).convolve g.positive,powerFn,request_eq g hk,
    ← Complex.neg_re,term,←sum_neg_distrib]
  apply congrArg Complex.re
  apply sum_congr rfl
  intro j _
  rw [Kernel.source,pow_succ]
  ring

lemma power_sum (g : Grid L n i) (s : Bool) (b : ℕ) :
    (∑' l, ‖coeffs (powerFn (ratio L n) b) s l‖) ≤ (Beta.Ahat (b+1):ℝ) := by
  obtain ⟨p,u,_,d⟩ := params g
  simp_rw [power_coeff]
  refine le_trans (le_of_eq ((Equiv.neg ℤ).tsum_eq (fun l => ‖Kernel.actualCoefficient s b (ratio L n) l‖))) ?_
  exact (Kernel.physical_l1 s b p.le u d).2

lemma piece_bound (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000)
    (b : ℕ) : ‖piece X Y w (15+b)‖ ≤ (Beta.powerTail (16+b):ℝ) := by
  let M : ℝ := (Beta.Bhat (15+b+1):ℝ)/(15+b+1).factorial
  have m : 0 ≤ M := by unfold M Beta.Bhat;push_cast;positivity
  have h (s : Bool) (a : Cycle n) : ‖piece X Y w (15+b) s a‖ ≤ (Beta.powerTail (16+b):ℝ) := by
    rw [Real.norm_eq_abs,piece]
    refine ((power_series g (15+b)).bound (by omega) m ?_ s a).trans
      ((mul_le_mul_of_nonneg_right (power_sum g s _) m).trans_eq ?_)
    · intro j
      simpa using high g B hw j (show 16 ≤ 15+b+1 by omega)
    · unfold M Beta.powerTail
      rw [show 15+b+1 = 16+b by omega]
      push_cast
      ring
  have z := (norm_nonneg _).trans (h true 0)
  exact (pi_norm_le_iff_of_nonneg z).mpr (fun s => (pi_norm_le_iff_of_nonneg z).mpr (h s))

def nonlinear (X Y : ℕ → ℝ) (w : Motion.space L n i) := ∑' b, piece X Y w b

theorem has_nonlinear (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000) :
    HasSum (piece X Y w) (nonlinear X Y w) := by
  apply Summable.hasSum
  rw [← summable_nat_add_iff 15]
  exact Summable.of_norm_bounded Beta.real_tail.1 (fun k => by
    rw [Nat.add_comm k 15]
    exact piece_bound g B hw k)

theorem truncate (g : Grid L n i) (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000) :
    ‖nonlinear X Y w - ∑ b ∈ range 15, piece X Y w b‖ < 4/10000000 := by
  have h := (hasSum_nat_add_iff' 15).mpr (has_nonlinear g B hw)
  exact lt_of_le_of_lt (h.norm_le_of_bounded Beta.real_tail.1.hasSum (fun k => by
    rw [Nat.add_comm k 15]
    exact piece_bound g B hw k)) Beta.real_tail.2

theorem full_nonlinear (g : Grid L n i) (hk : k.natAbs ≤ L-1)
    (B : InCells i n X Y) (hw : ‖w‖ ≤ 85/1000) :
    full L n k (nonlinear X Y w) =
      rest L n (k/L) (fun j => mass L n i j) + observe L n (k/L) (trial L n i X Y)
        - Motion.cosine X Y w k := by
  have h : HasSum (fun b => full L n k (piece X Y w b)) (full L n k (nonlinear X Y w)) :=
    (full L n k).toContinuousLinearMap.hasSum (has_nonlinear g B hw)
  simp_rw [full_piece g hk] at h
  exact (h.unique (equation g X Y w k).neg).trans (neg_sub ..)

end
end SphericalDesigns.Construction.Bridge
