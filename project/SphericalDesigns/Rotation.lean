import SphericalDesigns.Isometry
import SphericalDesigns.Legendre
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

open Set MeasureTheory
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
def axes3 (x y z : ℝ) : Ambient := WithLp.toLp 2 ![x,y,z]

@[simp] lemma axes3_zero (x y z : ℝ) : axes3 x y z 0=x := rfl
@[simp] lemma axes3_one (x y z : ℝ) : axes3 x y z 1=y := rfl
@[simp] lemma axes3_two (x y z : ℝ) : axes3 x y z 2=z := rfl

def rot (a : ℝ) (v : Ambient) : Ambient :=
  axes3 (Real.cos a*v 0-Real.sin a*v 1) (Real.sin a*v 0+Real.cos a*v 1) (v 2)

lemma rot_inv (a : ℝ) (v : Ambient) : rot (-a) (rot a v)=v := by
  ext i; fin_cases i <;> simp [rot] <;>
    first | linear_combination (v 0)*(Real.sin_sq_add_cos_sq a) |
                   linear_combination (v 1)*(Real.sin_sq_add_cos_sq a)

def zIso (a : ℝ) : Ambient ≃ₗᵢ[ℝ] Ambient where
  toFun := rot a
  invFun := rot (-a)
  left_inv := rot_inv a
  right_inv v := by simpa using rot_inv (-a) v
  map_add' v w := by ext i; fin_cases i <;> simp [rot] <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp [rot] <;> ring
  norm_map' v := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq,Fin.sum_univ_three,Fin.sum_univ_three]
    simp [rot,Real.norm_eq_abs]
    linear_combination ((v 0)^2+(v 1)^2)*(Real.sin_sq_add_cos_sq a)

lemma zIso_plus (a : ℝ) (y : Sphere2) :
    plus (sphereIso (zIso a) y) = Complex.exp (a*Complex.I)*plus y := by
  change (↑(Real.cos a*y.val 0-Real.sin a*y.val 1):ℂ)+ Complex.I*↑(Real.sin a*y.val 0+Real.cos a*y.val 1) =
    Complex.exp (a*Complex.I)*(↑(y.val 0)+Complex.I*↑(y.val 1))
  rw [Complex.exp_mul_I]
  push_cast
  linear_combination -(Complex.sin (a:ℂ))*(y.val 1:ℂ)*Complex.I_sq

lemma zIso_minus (a : ℝ) (y : Sphere2) :
    minus (sphereIso (zIso a) y) = Complex.exp ((-a:ℝ)*Complex.I)*minus y := by
  change (↑(Real.cos a*y.val 0-Real.sin a*y.val 1):ℂ)- Complex.I*↑(Real.sin a*y.val 0+Real.cos a*y.val 1) =
    Complex.exp ((-a:ℝ)*Complex.I)*(↑(y.val 0)-Complex.I*↑(y.val 1))
  rw [Complex.exp_mul_I]
  push_cast
  simp only [Complex.cos_neg,Complex.sin_neg]
  linear_combination -(Complex.sin (a:ℂ))*(y.val 1:ℂ)*Complex.I_sq

lemma zIso_z (a : ℝ) (p : Sphere2) : coord 2 (sphereIso (zIso a) p)=coord 2 p := rfl

/-- Half of the angular period negates any nonzero Fourier order. -/
lemma phase_pow (m : Nat) (hm : 0<m) :
    (Complex.exp (((Real.pi/(m:ℝ)):ℝ)*Complex.I))^m = -1 := by
  rw [←Complex.exp_nat_mul]
  push_cast
  have hn : (m:ℂ)≠0 := Nat.cast_ne_zero.mpr hm.ne'
  calc
    _ = Complex.exp ((Real.pi:ℂ)*Complex.I) := congrArg Complex.exp (by field_simp)
    _ = -1 := Complex.exp_pi_mul_I

theorem longitude_plus_zero (m : Nat) (hm : 0<m) (f : ℂ → ℂ) :
    (∫ p : Sphere2, (plus p)^m * f (coord 2 p) ∂normalizedArea) = 0 := by
  let a := Real.pi/(m:ℝ)
  have h := (normalized_iso (zIso a)).integral_comp (sphereIso (zIso a)).measurableEmbedding
    (fun p : Sphere2 => (plus p)^m * f (coord 2 p))
  change (∫ p : Sphere2, (plus (sphereIso (zIso a) p))^m * f (coord 2 (sphereIso (zIso a) p))
    ∂normalizedArea) = _ at h
  simp_rw [zIso_plus,zIso_z,mul_pow,show (Complex.exp ((a:ℂ)*Complex.I))^m= -1 from phase_pow _ hm,
    neg_one_mul,neg_mul,integral_neg] at h
  linear_combination -h/2

theorem longitude_minus_zero (m : Nat) (hm : 0<m) (f : ℂ → ℂ) :
    (∫ p : Sphere2, (minus p)^m * f (coord 2 p) ∂normalizedArea) = 0 := by
  let a := -(Real.pi/(m:ℝ))
  have h := (normalized_iso (zIso a)).integral_comp (sphereIso (zIso a)).measurableEmbedding
    (fun p : Sphere2 => (minus p)^m * f (coord 2 p))
  change (∫ p : Sphere2, (minus (sphereIso (zIso a) p))^m * f (coord 2 (sphereIso (zIso a) p))
    ∂normalizedArea) = _ at h
  have hphase : (Complex.exp (((-a:ℝ):ℂ)*Complex.I))^m= -1 := by simpa [a] using phase_pow _ hm
  simp_rw [zIso_minus,zIso_z,mul_pow,hphase,neg_one_mul,neg_mul,integral_neg] at h
  linear_combination -h/2

end
end SphericalDesigns.Polar
