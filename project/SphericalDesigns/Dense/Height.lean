import SphericalDesigns.Dense.Waves
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-! Heights are exact dyadics. Only the positive square root and the
reciprocal of the sine are enclosed by their submitted integers. -/
namespace SphericalDesigns.Dense
open Real
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

abbrev Z : ℝ := 2^110
abbrev T : ℝ := 2^82

def Beam.angle (a : Beam) := arccos (a.x/Z)
variable {a : Beam} {L q : ℕ}

lemma Zpos : 0 < Z := by norm_num [Z]
lemma Tpos : 0 < T := by norm_num [T]
@[simp] lemma cast_U : (U:ℝ) = Z := by norm_num [U,Z]
@[simp] lemma cast_one : (one:ℝ) = T := by norm_num [one,T]

lemma Foot.domain (f : Foot L q a) : 0 < (a.x:ℝ)/Z ∧ (a.x:ℝ)/Z < 1 := by
  have u : 0 < (a.x:ℝ) := by exact_mod_cast f.x0
  have v : (a.x:ℝ) < Z := by rw [←cast_U];exact_mod_cast f.x1
  exact ⟨div_pos u Zpos,(div_lt_one Zpos).mpr v⟩

lemma Foot.range (f : Foot L q a) : 0 < a.angle ∧ a.angle < π/2 :=
  ⟨arccos_pos.mpr f.domain.2,arccos_lt_pi_div_two.mpr f.domain.1⟩

lemma Foot.sin_pos (f : Foot L q a) : 0 < sin a.angle :=
  sin_pos_of_pos_of_lt_pi f.range.1 (by linarith only [f.range.2,pi_pos])

lemma Foot.cos_eq (f : Foot L q a) : cos a.angle = a.x/Z :=
  cos_arccos (by linarith only [f.domain.1]) f.domain.2.le

lemma Foot.exact_cos (f : Foot L q a) : Z*cos a.angle = a.x := by
  rw [f.cos_eq,mul_div_cancel₀ _ Zpos.ne']

lemma Foot.u_low (f : Foot L q a) : Z ≤ 256*(a.u:ℝ) := by
  rw [←cast_U];exact_mod_cast f.u0

lemma Foot.sin_error (f : Foot L q a) :
    |(a.u:ℝ)-Z*sin a.angle| ≤ 512 := by
  have m : |(a.x:ℝ)*a.x+a.u*a.u-Z*Z| ≤ 2*Z := by
    rw [←cast_U];exact_mod_cast f.unit
  have k : (a.x:ℝ)*a.x + (Z*sin a.angle)^2 = Z*Z := by
    rw [←f.exact_cos]
    nlinarith only [congrArg (Z^2 * ·) (sin_sq_add_cos_sq a.angle)]
  rw [show (a.x:ℝ)*a.x+a.u*a.u-Z*Z =
    (a.u-Z*sin a.angle)*(a.u+Z*sin a.angle) by linarith only [k],abs_mul,
      abs_of_pos (by have := f.u_pos;have := f.sin_pos;unfold Z; positivity :
        (0:ℝ) < a.u+Z*sin a.angle)] at m
  apply le_of_mul_le_mul_right _ (show (0:ℝ) < a.u+Z*sin a.angle by
    have := f.u_pos;have := f.sin_pos;unfold Z; positivity)
  exact m.trans (by linarith only [f.u_low,mul_pos Zpos f.sin_pos])

lemma Foot.sin_low (f : Foot L q a) : 1/512 ≤ sin a.angle := by
  apply le_of_mul_le_mul_left _ Zpos
  unfold Z
  have j := f.u_low
  have b := (abs_le.mp f.sin_error).2
  unfold Z at j b
  linarith only [j,b]

lemma Foot.inv_bound (f : Foot L q a) : |(a.inv:ℝ)| ≤ 256*Z := by
  rw [abs_of_pos (by exact_mod_cast f.r0 : 0 < (a.inv:ℝ)),←cast_U]
  exact_mod_cast f.r1

lemma Foot.inv_error (f : Foot L q a) : |(a.inv:ℝ)-Z/sin a.angle| ≤ 2^27 := by
  have m : |(a.u:ℝ)*a.inv-Z*Z| ≤ 256*Z := by
    rw [←cast_U];exact_mod_cast f.reciprocal
  have h : |((a.u:ℝ)-Z*sin a.angle)*a.inv| ≤ 512*(256*Z) := by
    rw [abs_mul]
    exact mul_le_mul f.sin_error f.inv_bound (abs_nonneg _) (by norm_num)
  apply le_of_mul_le_mul_right _ (mul_pos Zpos f.sin_pos)
  rw [←abs_of_pos (mul_pos Zpos f.sin_pos),←abs_mul,abs_of_pos (mul_pos Zpos f.sin_pos)]
  have w : ((a.inv:ℝ)-Z/sin a.angle)*(Z*sin a.angle) =
      (a.u*a.inv-Z*Z)-(a.u-Z*sin a.angle)*a.inv := by
    have := f.sin_pos
    field_simp;ring
  rw [w]
  exact (abs_sub ..).trans ((add_le_add m h).trans (by
    have k := mul_le_mul_of_nonneg_left f.sin_low Zpos.le
    unfold Z at k ⊢;linarith only [k]))

lemma Foot.proportion (f : Foot L q a) (h : L ≤ 999) :
    (q:ℝ) ≤ 4*L*sin a.angle ∧ 142*L*sin a.angle ≤ 100*q := by
  have u : 4*(L:ℝ)*a.u ≥ (q:ℝ)*Z+2^40 := by
    rw [←cast_U];exact_mod_cast f.lower
  have v : 142*(L:ℝ)*a.u+2^40 ≤ 100*(q:ℝ)*Z := by
    rw [←cast_U];exact_mod_cast f.upper
  have j : (L:ℝ) ≤ 999 := by exact_mod_cast h
  have w := mul_le_mul_of_nonneg_left (abs_le.mp f.sin_error).1 (Nat.cast_nonneg (α:=ℝ) L)
  have b := mul_le_mul_of_nonneg_left (abs_le.mp f.sin_error).2 (Nat.cast_nonneg (α:=ℝ) L)
  constructor <;> apply le_of_mul_le_mul_right _ Zpos <;> linarith only [u,v,j,w,b]

end
end SphericalDesigns.Dense
