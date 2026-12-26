import SphericalDesigns.Rotation
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
namespace SphericalDesigns
open Set MeasureTheory
open scoped BigOperators
noncomputable section

/-- Expectation is a *bounded* functional in the uniform norm. This permits
differentiating an identity of continuous test functions, not an unjustified
interchange of an unbounded derivative and integration. -/
def areaMean : C(Sphere2,ℝ) →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun := fun f => ∫ p, f p ∂normalizedArea
      map_add' := fun f g => by
        simpa only [ContinuousMap.add_apply] using integral_add (continuous_integrable f) (continuous_integrable g)
      map_smul' := fun r f => by simp [integral_const_mul] } 1
    (by intro f; simpa using norm_integral_le_of_norm_le_const
          (μ:=normalizedArea) (Filter.Eventually.of_forall (fun p => f.norm_coe_le_norm p)))

def moment (a b c : ℕ) : ℝ := areaMean (mon a b c)

private def rx (s : ℝ) : C(Sphere2,ℝ) := Real.cos s • coordinate 0 - Real.sin s • coordinate 1
private def ry (s : ℝ) : C(Sphere2,ℝ) := Real.sin s • coordinate 0 + Real.cos s • coordinate 1
private lemma rx_deriv : HasDerivAt rx (-(coordinate 1)) 0 := by
  simpa [rx] using ((Real.hasDerivAt_cos 0).smul_const (coordinate 0)).sub
    ((Real.hasDerivAt_sin 0).smul_const (coordinate 1))
private lemma ry_deriv : HasDerivAt ry (coordinate 0) 0 := by
  simpa [ry] using ((Real.hasDerivAt_sin 0).smul_const (coordinate 0)).add
    ((Real.hasDerivAt_cos 0).smul_const (coordinate 1))

private lemma rotated_mean (a b c : ℕ) (s : ℝ) :
    areaMean (rx s^a * ry s^b * (coordinate 2)^c) = moment a b c :=
  (normalized_iso (Polar.zIso s)).integral_comp (sphereIso (Polar.zIso s)).measurableEmbedding (mon a b c)

/-- Infinitesimal rotation of x^(a+1)y^(b+1)z^c gives the exact moment transfer
between coordinates on S². Works also if one or more moments vanish. -/
theorem moment_transfer (a b c : ℕ) :
    (a+1:ℕ) * moment a (b+2) c = (b+1:ℕ)*moment (a+2) b c := by
  let F := fun s => rx s^(a+1) * ry s^(b+1) * (coordinate 2)^c
  let d : C(Sphere2,ℝ) := -((a+1:ℕ):ℝ) • mon a (b+2) c + ((b+1:ℕ):ℝ) • mon (a+2) b c
  have derivF : HasDerivAt F d 0 := by
    convert (((rx_deriv.fun_pow (a+1)).mul (ry_deriv.fun_pow (b+1))).mul_const ((coordinate 2)^c)) using 1
    ext p
    simp [d,mon,rx,ry,pow_add,nsmul_eq_mul]
    ring
  have dmean := areaMean.hasFDerivAt.comp_hasDerivAt 0 derivF
  have eqn : (areaMean ∘ F) = fun _ => moment (a+1) (b+1) c := funext (rotated_mean (a+1) (b+1) c)
  rw [eqn] at dmean
  have h : areaMean d=0 := dmean.unique (hasDerivAt_const _ _)
  simp only [d,map_add,map_smul,smul_eq_mul,neg_mul] at h
  unfold moment
  linarith

lemma moment_yz_swap (a b c : ℕ) : moment a b c = moment a c b := by
  let e : Equiv.Perm (Fin 3) := Equiv.swap 1 2
  have h := (normalized_iso (permIso e)).integral_comp (sphereIso (permIso e)).measurableEmbedding (mon a b c)
  change (∫ p : Sphere2, (coordinate 0 (sphereIso (permIso e) p))^a *
    (coordinate 1 (sphereIso (permIso e) p))^b *
    (coordinate 2 (sphereIso (permIso e) p))^c ∂normalizedArea) = _ at h
  simp_rw [coordinate_perm] at h
  change (∫ p : Sphere2, (coordinate 0 p)^a * (coordinate 1 p)^b * (coordinate 2 p)^c ∂normalizedArea) = _
  symm
  convert h using 1
  apply integral_congr_ae
  filter_upwards with p
  simp [e,Equiv.swap_apply_def,mon]
  ring

theorem moment_sphere (a b c : ℕ) :
   moment (a+2) b c + moment a (b+2) c + moment a b (c+2) = moment a b c := by
  have h := congrArg areaMean (mon_step a b c)
  change areaMean (mon a b (c+2)) = _ at h
  simp only [map_sub] at h
  unfold moment
  linarith

theorem one_coordinate_rec (a : ℕ) :
    (a+3:ℕ) * moment (a+2) 0 0 = (a+1:ℕ) * moment a 0 0 := by
  have h₁ := moment_transfer a 0 0
  have h₂ := moment_sphere a 0 0
  rw [moment_yz_swap a 0 2] at h₂
  push_cast at *
  nlinarith only [h₁,h₂,show (a:ℝ)*(moment (a+2) 0 0+moment a 2 0+moment a 2 0)=(a:ℝ)*moment a 0 0 from congrArg ((a:ℝ)*·) h₂]

lemma moment_zero : moment 0 0 0 = 1 := by
  change (∫ p : Sphere2, (coordinate 0 p)^0*(coordinate 1 p)^0*(coordinate 2 p)^0 ∂normalizedArea) = 1
  simp

lemma moment_one : moment 1 0 0 = 0 := by
  change (∫ p : Sphere2, (coordinate 0 p)^1*(coordinate 1 p)^0*(coordinate 2 p)^0 ∂normalizedArea) = 0
  simp [coord_integral_zero]

theorem pure_even (k : ℕ) : moment (2*k) 0 0 = 1/(2*(k:ℝ)+1) := by
  induction k with
  | zero => simpa using moment_zero
  | succ k ih =>
    rw [Nat.mul_succ]
    have h := one_coordinate_rec (2*k)
    rw [ih] at h
    push_cast at *
    have hp : 2*(k:ℝ)+1 ≠ 0 := by positivity
    have hq : 2*((k:ℝ)+1)+1 ≠ 0 := by positivity
    apply (eq_div_iff hq).mpr
    field_simp at h
    nlinarith

theorem pure_odd (k : ℕ) : moment (2*k+1) 0 0 = 0 := by
  induction k with
  | zero => simpa using moment_one
  | succ k ih =>
    have h := one_coordinate_rec (2*k+1)
    rw [ih,mul_zero] at h
    have hd : (↑(2*k+1+3):ℝ) ≠ 0 := by positivity
    have eq := (mul_eq_zero.mp h).resolve_left hd
    convert eq using 1 <;> congr 2 <;> omega

end
end SphericalDesigns
