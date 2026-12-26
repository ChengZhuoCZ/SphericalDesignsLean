import SphericalDesigns.Dense.Separation
import SphericalDesigns.Dense.Frame

/-! Every labelled vertex moves by the sphere exponential of a
two-dimensional tangent vector, divided by L. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open Construction.Latitude.PhysicalMass954.BoxCert (south east tangent_orth)
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

abbrev Move (A : Chart) := EuclideanSpace ℝ (Node A × Bool)

variable {A : Chart} {t : ℕ}

def velocity (x : Node A) : Move A →ₗ[ℝ] Ambient where
  toFun w := (w (x,true)/A.L) • south (theta x) (phi x) +
    (w (x,false)/A.L) • east (phi x)
  map_add' u v := by simp only [PiLp.add_apply,add_div,add_smul];abel
  map_smul' c w := by
    simp only [PiLp.smul_apply,smul_eq_mul,mul_div_assoc,RingHom.id_apply,smul_add,smul_smul]

lemma orth (x : Node A) (w : Move A) : ⟪(seed x).val,velocity x w⟫=0 := by
  have h := tangent_orth (theta x) (phi x)
  simp only [seed,velocity,LinearMap.coe_mk,AddHom.coe_mk,inner_add_right,real_inner_smul_right,
    h.1,h.2.1,mul_zero,add_zero]

def shifted (w : Move A) (x : Node A) := exponential (seed x) (velocity x w) (orth x w)
def square (w : Move A) (x : Node A) := w (x,true)^2+w (x,false)^2

lemma shift_cont (x : Node A) : Continuous fun w : Move A => shifted w x :=
  continuous_exp_field _ _ _ (velocity x).continuous_of_finiteDimensional

lemma move_total (w : Move A) : (∑ x, square w x)=‖w‖^2 := by
  rw [EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type]
  simp only [square,Fintype.sum_bool,Real.norm_eq_abs,sq_abs]

lemma velocity_length (w : Move A) (x : Node A) (h : Layout A) :
    (A.L*‖velocity x w‖)^2 = square w x := by
  obtain ⟨_,_,se,ss,ee⟩ := tangent_orth (theta x) (phi x)
  have es : ⟪east (phi x),south (theta x) (phi x)⟫=0 := (real_inner_comm ..).trans se
  rw [mul_pow,←real_inner_self_eq_norm_sq]
  simp only [velocity,LinearMap.coe_mk,AddHom.coe_mk,inner_add_left,inner_add_right,
    real_inner_smul_left,real_inner_smul_right,ss,se,es,ee,mul_zero,zero_add,add_zero,mul_one,square]
  have := h.lp
  field_simp

def radius (A : Chart) : ℝ := A.r/1000

lemma Layout.shifted_inj (h : Layout A) (w : Move A) (c : ‖w‖ ≤ radius A) :
    Function.Injective (shifted w) := by
  apply h.protected
  intro x
  apply (exponential_distance ..).trans
  rw [le_div_iff₀ h.lp,mul_comm]
  apply le_trans _ c
  apply (sq_le_sq₀ (by positivity) (norm_nonneg _)).mp
  rw [velocity_length w x h,←move_total]
  exact single_le_sum (fun _ _ => by unfold square;positivity) (mem_univ x)

def cloud (t : ℕ) (w : Move A) : Rows t := ∑ x, observation t (shifted w x)
def initial (t : ℕ) (A : Chart) : Rows t := ∑ x : Node A, observation t (seed x)

lemma cloud_cont (t : ℕ) (A : Chart) : Continuous (cloud (A:=A) t) :=
  continuous_finset_sum _ fun i _ =>
    (cutRows t).continuous.comp ((continuous_scaledRows t).comp (shift_cont i))

def jacobian (t : ℕ) (A : Chart) : Move A →L[ℝ] Rows t :=
  ∑ x : Node A, (cutRows t).comp ((trueLinear t (seed x)).comp (velocity x).toContinuousLinearMap)

lemma apply_jacobian (t : ℕ) (w : Move A) :
    jacobian t A w = ∑ x : Node A, cutRows t (trueLinear t (seed x) (velocity x w)) := by
  simp only [jacobian,ContinuousLinearMap.sum_apply,ContinuousLinearMap.comp_apply,
    LinearMap.coe_toContinuousLinearMap']

theorem taylor (h : Layout A) (e : A.L=t+1) (w : Move A) :
    ‖cloud t w-initial t A-jacobian t A w‖ ≤ √3/8*‖w‖^2 := by
  rw [cloud,initial,apply_jacobian,←sum_sub_distrib,←sum_sub_distrib,←move_total,mul_sum]
  apply (norm_sum_le ..).trans
  apply sum_le_sum;intro i _
  rw [←velocity_length _ _ h,observation,observation,←map_sub,←map_sub]
  refine (cut_le _).trans ?_
  rw [e,Nat.cast_add,Nat.cast_one]
  exact linear_taylor t _ _ (orth i w)

end
end SphericalDesigns.Dense
