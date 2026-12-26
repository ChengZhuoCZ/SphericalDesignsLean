import SphericalDesigns.TrueCloud
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
open Metric
open scoped RealInnerProductSpace
namespace SphericalDesigns.Polar
noncomputable section

/-- Sphere exponential in ambient coordinates, including the zero tangent
without any arbitrary choice of direction. A zero chart autodefines chart(0)=p. -/
def ambientExponential (p:Sphere2) (w:Ambient):Ambient:=
   Real.cos ‖w‖ • p.val + Real.sinc ‖w‖ • w

lemma sinc_mul (x:ℝ) : Real.sinc x*x=Real.sin x:=by
  by_cases hx:x=0
  · simp [hx]
  · rw[Real.sinc_of_ne_zero hx,div_mul_cancel₀ _ hx]

lemma exponential_unit (p:Sphere2) (w:Ambient) (h:⟪p.val,w⟫=0): ‖ambientExponential p w‖=1 :=by
  apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
  rw[←real_inner_self_eq_norm_sq]
  simp only[ambientExponential,inner_add_left,inner_add_right,real_inner_smul_left,real_inner_smul_right,
    h,real_inner_comm p.val w,real_inner_self_eq_norm_sq,mem_sphere_zero_iff_norm.mp p.property]
  simp only [norm_smul,Real.norm_eq_abs,mul_pow,sq_abs,mem_sphere_zero_iff_norm.mp p.property,mul_zero,zero_add,add_zero,mul_one,one_pow]
  have a:=(congrArg (fun a:ℝ=>a^2) (sinc_mul ‖w‖))
  change (Real.sinc ‖w‖ * ‖w‖)^2=Real.sin ‖w‖^2 at a
  nlinarith only [Real.sin_sq_add_cos_sq ‖w‖,a]

def exponential (p:Sphere2) (w:Ambient) (h:⟪p.val,w⟫=0):Sphere2:=
  ⟨ambientExponential p w,mem_sphere_zero_iff_norm.mpr (exponential_unit p w h)⟩

lemma exponential_initial (p:Sphere2)(h:⟪p.val,(0:Ambient)⟫=0):exponential p 0 h=p:=by
  apply Subtype.ext;simp [exponential,ambientExponential]
lemma continuous_ambient (p:Sphere2):Continuous (ambientExponential p):=by
  change Continuous (fun w:Ambient=>Real.cos ‖w‖ • p.val + Real.sinc ‖w‖ • w)
  exact ((Real.continuous_cos.comp continuous_norm).smul continuous_const).add
    ((Real.continuous_sinc.comp continuous_norm).smul continuous_id)

lemma continuous_exp_field {V:Type*}[TopologicalSpace V] (p:Sphere2)(v:V→Ambient)
    (h:∀u,⟪p.val,v u⟫=0) (c:Continuous v):Continuous (fun u=>exponential p (v u) (h u)) :=
  ((continuous_ambient p).comp c).subtype_mk _

def moveFrame (p:Sphere2) (w:Ambient) (h:⟪p.val,w⟫=0) (hw:w≠0):Frame where
  a:=p
  b:=⟨‖w‖⁻¹ • w,by rw[mem_sphere_zero_iff_norm,norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity),
                      inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw)]⟩
  perp:=by change ⟪p.val,‖w‖⁻¹ • w⟫=0;rw[real_inner_smul_right,h,mul_zero]

lemma exponential_eq_circle (p:Sphere2) (w:Ambient) (h:⟪p.val,w⟫=0) (hw:w≠0):
    exponential p w h=(moveFrame p w h hw).circle ‖w‖:=by
  apply Subtype.ext
  change _=Real.cos ‖w‖ • p.val+Real.sin ‖w‖ • (‖w‖⁻¹ • w)
  rw[smul_smul];simp [exponential,ambientExponential,Real.sinc_of_ne_zero (norm_ne_zero_iff.mpr hw),div_eq_mul_inv]

theorem exponential_distance (p:Sphere2) (w:Ambient) (h:⟪p.val,w⟫=0):
    dist (exponential p w h) p≤‖w‖ :=by
  by_cases hw:w=0
  · subst w;rw[exponential_initial];simp
  let F:=moveFrame p w h hw
  have ha:F.circle 0=p:=by apply Subtype.ext;simp [Frame.circle,Frame.atAmbient,F,moveFrame]
  rw[exponential_eq_circle p w h hw]
  change dist (F.circle ‖w‖) p≤_
  rw[←ha]
  simpa using F.circle_dist ‖w‖ 0
end
end SphericalDesigns.Polar
