import SphericalDesigns.Bessel.Recursion

/-! A posteriori verification for the Bessel recurrence, I.
For 0 ≤ a ≤ 2, E(a,x,y)/(2+a) is a decreasing function of a,
preserved by (x,y) ↦ (y,a*y-x) at fixed a. We propagate the
square of an error bound, avoiding division at a=2. -/
namespace SphericalDesigns.Construction.Enclosure
open Real
noncomputable section
set_option maxHeartbeats 1200000

def energy (a x y : ℝ) := x^2+y^2-a*x*y
def Small (a x y R : ℝ) := energy a x y ≤ (2+a)*R^2

variable {a b x y z R ε : ℝ}

lemma Small.mono (p : 0 ≤ a) (ab : a ≤ b) (h : Small a x y R) :
    Small b x y R := by
  have bp := p.trans ab
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 2+a)
  have q := mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ 2+b)
  have r := mul_nonneg (sub_nonneg.mpr ab) (sq_nonneg (x+y))
  unfold energy at *
  linarith only [q,r]

lemma Small.initial (p : 0 ≤ a) (l : |x| ≤ ε) (r : |y| ≤ ε) :
    Small a x y ε := by
  have ep := (abs_nonneg _).trans l
  have q := mul_le_mul l r (abs_nonneg y) ep
  rw [←abs_mul] at q
  have u := mul_le_mul_of_nonneg_left ((neg_le_abs _).trans q) p
  have t := pow_le_pow_left₀ (abs_nonneg _) l 2
  have v := pow_le_pow_left₀ (abs_nonneg _) r 2
  rw [sq_abs] at t v
  unfold Small energy
  linarith only [u,t,v]

lemma Small.delta (p : 0 ≤ a) (u : a ≤ 2) (rp : 0 ≤ R) (h : Small a x y R) :
    |y-x| ≤ 2*R := by
  rw [←sq_le_sq₀ (abs_nonneg _) (by positivity : 0 ≤ 2*R),sq_abs]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 2+a)
  unfold Small energy at h
  linarith only [h,mul_nonneg (sub_nonneg.mpr u) (sq_nonneg (x+y))]

lemma Small.slope (p : 0 ≤ a) (u : a ≤ 2) (rp : 0 ≤ R) (h : Small a x y R) :
    |a*y-2*x| ≤ 2*(2+a)*R := by
  rw [←sq_le_sq₀ (abs_nonneg _) (by positivity : 0 ≤ 2*(2+a)*R),sq_abs]
  have h1 := mul_nonneg (sub_nonneg.mpr ((sq_le_sq₀ p (by norm_num)).mpr u)) (sq_nonneg y)
  have h2 : 0 ≤ (1+a)*(2+a)*R^2 := by positivity
  unfold Small energy at h
  linarith only [h,h1,h2]

lemma Small.next (p : 0 ≤ a) (u : a ≤ 2) (rp : 0 ≤ R) (h : Small a x y R)
    (v : |x+z-a*y| ≤ ε) : Small a y z (R+ε) := by
  let e := x+z-a*y
  have vp : |e| ≤ ε := v
  have ep := (abs_nonneg _).trans vp
  have r := mul_le_mul (h.slope p u rp) vp (abs_nonneg e) (by positivity)
  rw [←abs_mul] at r
  have q := pow_le_pow_left₀ (abs_nonneg _) vp 2
  rw [sq_abs] at q
  have eq : energy a y z = energy a x y + (a*y-2*x)*e + e^2 := by
    unfold energy e;ring
  unfold Small at h ⊢
  rw [eq]
  linarith only [h,(le_abs_self _).trans r,q,show 0 ≤ (1+a)*ε^2 by positivity]

end
end SphericalDesigns.Construction.Enclosure

