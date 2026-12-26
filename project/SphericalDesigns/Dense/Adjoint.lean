import SphericalDesigns.Dense.Shift
import SphericalDesigns.Box954.CanonicalRight

/-! The derivative is onto the invariant rows, and its least-norm
right inverse is controlled by the same quadratic form. -/
namespace SphericalDesigns.Dense
open Real Finset Polar CanonicalRight
open scoped RealInnerProductSpace InnerProduct
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192
variable {A : Chart} {t : ℕ}

def pullback (A : Chart) (y : Rows t) : Move A :=
  WithLp.toLp 2 fun a => evaluate y (theta a.1) (phi a.1) a.2 / A.L

lemma transpose (h : Layout A) (y : Rows t) : ((jacobian t A)†) y = pullback A y := by
  apply ext_inner_right ℝ;intro w
  rw [ContinuousLinearMap.adjoint_inner_left,apply_jacobian,inner_sum,
    EuclideanSpace.inner_eq_star_dotProduct]
  unfold dotProduct
  simp only [Pi.star_apply,star_trivial,Fintype.sum_prod_type,Fintype.sum_bool]
  apply sum_congr rfl;intro x _
  have a : velocity x w = (w (x,true)/A.L) • dir (theta x) (phi x) true +
      (w (x,false)/A.L) • dir (theta x) (phi x) false := rfl
  simp only [a,seed,map_add,map_smul,inner_add_right,real_inner_smul_right,
    adjoint_value y _ _ (h.sin x)]
  change _ = w (x,true)*(evaluate y (theta x) (phi x) true/A.L) +
    w (x,false)*(evaluate y (theta x) (phi x) false/A.L)
  ring

lemma jacobian_energy (h : Layout A) (y : Rows t) :
    ‖((jacobian t A)†) y‖^2 = totalPower A y / (A.L:ℝ)^2 := by
  rw [transpose h,EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type,totalPower,sum_div]
  simp only [Fintype.sum_bool,pullback,PiLp.toLp_apply,Real.norm_eq_abs,sq_abs,div_pow,power,
    directionSq,add_div]

def delta (A : Chart) := A.margin/(100*(A.L:ℝ)^2)

lemma Layout.delta_pos (h : Layout A) : 0 < delta A := by
  have := h.lp;have := h.pos
  unfold delta;positivity

variable {D F : Data} {ps : List Plan}

theorem Ready.lower (z : Ready A D F ps) (e : A.L=t+1) (y : Rows t) :
    delta A*‖y‖^2+reserve A y ≤ ‖((jacobian t A)†) y‖^2 := by
  rw [jacobian_energy (layout z.geo),delta]
  have h := (layout z.geo).lp
  field_simp
  linarith only [z.frame e y]

theorem Ready.coercive (z : Ready A D F ps) (e : A.L=t+1) (y : Rows t) :
    √(delta A)*‖y‖ ≤ ‖((jacobian t A)†) y‖ := by
  apply (sq_le_sq₀ (by positivity) (norm_nonneg _)).mp
  rw [mul_pow,sq_sqrt (layout z.geo).delta_pos.le]
  exact (le_add_of_nonneg_right (reserve_nonneg A y)).trans (z.lower e y)

theorem Ready.unit (z : Ready A D F ps) (e : A.L=t+1) : IsUnit (CanonicalRight.gram (jacobian t A)) :=
  unit_of_coercive _ (sqrt_pos.mpr (layout z.geo).delta_pos) (z.coercive e)

end
end SphericalDesigns.Dense
