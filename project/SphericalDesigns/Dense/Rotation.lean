import SphericalDesigns.Dense.Height
import Mathlib.Analysis.Complex.Basic

/-! One rotation controls all harmonics of a given parity. The
inductive estimate uses the norm of the true step, which is one. -/
namespace SphericalDesigns.Dense
open Real
noncomputable section
set_option maxHeartbeats 1700000
set_option maxRecDepth 8192

def spin (t : ℝ) : ℂ := ⟨cos t,sin t⟩
def unitPair (x y : ℤ) : ℂ := ⟨x/Z,y/Z⟩
def Beam.value (a : Beam) (d p j : ℕ) := unitPair (a.R d p j) (a.I d p j)
def freq (p j : ℕ) : ℝ := 2*(j:ℝ)+p

lemma spin_add (s t : ℝ) : spin (s+t) = spin s * spin t := by
  apply Complex.ext <;> simp [spin,cos_add,sin_add,add_comm]

lemma spin_norm (t : ℝ) : ‖spin t‖ = 1 := by
  rw [Complex.norm_def,Complex.normSq_apply,spin]
  simp only [←sq,cos_sq_add_sin_sq,Real.sqrt_one]

variable {a : Beam} {d L q p j : ℕ}

lemma Foot.cos_step (f : Foot L q a) : |(a.c:ℝ)/Z - cos (2*a.angle)| ≤ 1/Z := by
  have e : |Z*((a.c:ℝ)+Z)-2*a.x*a.x| ≤ Z := by
    rw [←cast_U];exact_mod_cast f.steps.2.2.1
  rw [cos_two_mul,f.cos_eq,abs_le]
  rw [abs_le] at e
  unfold Z at *
  constructor <;> linarith only [e.1,e.2]

lemma Foot.sin_step (f : Foot L q a) : |(a.s:ℝ)/Z - sin (2*a.angle)| ≤ 1025/Z := by
  have e : |Z*(a.s:ℝ)-2*a.x*a.u| ≤ Z := by
    rw [←cast_U];exact_mod_cast f.steps.2.2.2
  have v : |(a.x:ℝ)| ≤ Z := by
    rw [abs_of_pos (by exact_mod_cast f.x0 : 0 < (a.x:ℝ)),←cast_U]
    exact_mod_cast f.x1.le
  have h := mul_le_mul v f.sin_error (abs_nonneg _) Zpos.le
  rw [←abs_mul,abs_le] at h
  rw [sin_two_mul,f.cos_eq,abs_le]
  rw [abs_le] at e
  unfold Z at *
  constructor <;> linarith only [h.1,h.2,e.1,e.2]

lemma Foot.rot (f : Foot L q a) :
    ‖unitPair a.c a.s - spin (2*a.angle)‖ ≤ 1026/Z :=
  (Complex.norm_le_abs_re_add_abs_im _).trans ((add_le_add f.cos_step f.sin_step).trans
    (by norm_num [Z]))

lemma value_bound (a : Beam) (d p j : ℕ) : ‖a.value d p j‖ ≤ 4 := by
  have h (z : ℤ) : |(field d 111 z j:ℝ)/Z| ≤ 2 := by
    rw [abs_div,abs_of_pos Zpos,div_le_iff₀ Zpos]
    have v : |(field d 111 z j:ℝ)| ≤ 2^111 := by exact_mod_cast field_bound ..
    exact v.trans (by norm_num [Z])
  exact (Complex.norm_le_abs_re_add_abs_im _).trans
    ((add_le_add (h (a.C p)) (h (a.S p))).trans (by norm_num))

lemma Wave.start (h : Wave d p a) (b : p ≤ 1) (f : Foot L q a) :
    ‖a.value d p 0-spin (freq p 0*a.angle)‖ ≤ 512/Z := by
  rw [Beam.value,h.r0,h.i0]
  rcases show p=0 ∨ p=1 by omega with rfl|rfl
  · norm_num [spin,unitPair,freq,Z,U]
  · apply (Complex.norm_le_abs_re_add_abs_im _).trans
    simp only [Complex.sub_re,Complex.sub_im,spin,unitPair,freq,if_neg (by decide : ¬1=0),
      Nat.cast_zero,mul_zero,Nat.cast_one,zero_add,one_mul,f.cos_eq,sub_self,abs_zero]
    have e := abs_le.mp f.sin_error
    rw [abs_le];unfold Z at *
    constructor <;> linarith only [e.1,e.2]

lemma Wave.step (h : Wave d p a) (m : j+1 < d) :
    ‖a.value d p (j+1)-unitPair a.c a.s*a.value d p j‖ ≤ 64/Z := by
  have u : |Z*(a.R d p (j+1):ℝ)-(a.c*(a.R d p j:ℝ)-a.s*(a.I d p j:ℝ))| ≤ 2^115 := by
    rw [←cast_U];exact_mod_cast h.re j m
  have v : |Z*(a.I d p (j+1):ℝ)-(a.s*(a.R d p j:ℝ)+a.c*(a.I d p j:ℝ))| ≤ 2^115 := by
    rw [←cast_U];exact_mod_cast h.im j m
  apply (Complex.norm_le_abs_re_add_abs_im _).trans
  simp only [Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im,Beam.value,unitPair]
  rw [abs_le] at u v
  refine (add_le_add (b:=32/Z) (d:=32/Z) ?_ ?_).trans (by norm_num [Z])
  all_goals rw [abs_le];unfold Z at *;constructor <;> linarith only [u.1,u.2,v.1,v.2]

lemma Wave.local_step (h : Wave d p a) (f : Foot L q a) (m : j+1 < d) :
    ‖a.value d p (j+1)-spin (2*a.angle)*a.value d p j‖ ≤ 4200/Z := by
  refine (norm_sub_le_norm_sub_add_norm_sub _ (unitPair a.c a.s*a.value d p j) _).trans ?_
  rw [←sub_mul,norm_mul]
  exact (add_le_add (h.step m) (mul_le_mul f.rot (value_bound ..) (norm_nonneg _)
    (by unfold Z;positivity))).trans (by norm_num [Z])

theorem Wave.close (h : Wave d p a) (b : p ≤ 1) (f : Foot L q a) (w : d ≤ 512)
    (m : j < d) : ‖a.value d p j-spin (freq p j*a.angle)‖ ≤ 2/10^27 := by
  have e : ‖a.value d p j-spin (freq p j*a.angle)‖ ≤ 512/Z + j*(4200/Z) := by
    induction j with
    | zero => simpa using h.start b f
    | succ j ih =>
      rw [show freq p (j+1)*a.angle = 2*a.angle+freq p j*a.angle by
        unfold freq;push_cast;ring,spin_add]
      refine (norm_sub_le_norm_sub_add_norm_sub _ (spin (2*a.angle)*a.value d p j) _).trans ?_
      rw [←mul_sub,norm_mul,spin_norm,one_mul]
      push_cast
      linarith only [h.local_step f m,ih (by omega)]
  have v : (j:ℝ) ≤ 512 := by exact_mod_cast m.le.trans w
  unfold Z at e
  linarith only [v,e]

end
end SphericalDesigns.Dense
