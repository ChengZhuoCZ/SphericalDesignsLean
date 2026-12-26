import SphericalDesigns.Motion.Continuity

/-! Canonical right inverse in the actual parameter space. The
initial and nonlinear errors are estimated together. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar CanonicalRight
open scoped RealInnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 1600000
variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

def changeMotion (X Y : ℕ → ℝ) (w : space L n i) : space L n i :=
  -solve (J L n i X Y) (value X Y w - J L n i X Y w)

theorem unit (cert : Arc.Matrices) (g : Grid L n i) (hi : i.val < 25)
    (big : 1000 ≤ L) (B : Arc.UniformCells i n X Y) : IsUnit (gram (J L n i X Y)) :=
  unit_of_coercive _ (by positivity : 0 < √(17/10000)) (lower cert g hi big B)

theorem self (cert : Arc.Matrices) (six : Dual.Six) (g : Grid L n i) (hi : i.val < 25)
    (big : 1000 ≤ L) (B : Arc.UniformCells i n X Y)
    {w : space L n i} (cap : ‖w‖ ≤ 85/1000) :
    ‖changeMotion X Y w‖ ≤ 84/1000 := by
  rw [changeMotion,norm_neg]
  apply exact_dual _ (unit cert g hi big B) _ (by norm_num)
  intro y
  have rem := (taylor g.positive X Y w).trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (norm_nonneg _) cap 2) (by positivity))
  have a := Aliases.combined cert six g hi big B y _ rem
  rw [←samples_eq g (B.inCells hi),Real.sqrt_sq (norm_nonneg _),
      show Aliases.initial L n i X Y +
       (value X Y w - Aliases.initial L n i X Y - J L n i X Y w) =
       value X Y w - J L n i X Y w by abel] at a
  exact (le_abs_self _).trans a

theorem residual_zero (cert : Arc.Matrices) (g : Grid L n i) (hi : i.val < 25)
    (big : 1000 ≤ L) (B : Arc.UniformCells i n X Y) {w : space L n i}
    (fixed : changeMotion X Y w = w) : value X Y w = 0 := by
  have h := congrArg (J L n i X Y) fixed
  rw [changeMotion,map_neg,solves _ (unit cert g hi big B),neg_sub] at h
  exact sub_eq_self.mp h

theorem cont {T : Type*} [TopologicalSpace T] {U V : T → ℕ → ℝ} {w : T → space L n i}
    (cert : Arc.Matrices) (g : Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (B : ∀ x, Arc.UniformCells i n (U x) (V x)) (hx : Coordinates n U)
    (hy : Coordinates n V) (hw : Continuous w) :
    Continuous fun x => changeMotion (U x) (V x) (w x) := by
  have h := J_cont L i hx hy
  have c := CanonicalRight.cont h (fun x => unit cert g hi big (B x))
  exact (c.clm_apply ((value_cont hx hy hw).sub (h.clm_apply hw))).neg

end
end SphericalDesigns.Construction.Motion

