import SphericalDesigns.Stencil.Data
import SphericalDesigns.VerifiedDot.Signed

/-! Reversed DFT weights. The candidate recurrence is checked in a
single signed integer word for each component. -/
namespace SphericalDesigns.Construction.Transform
open Real BoxFFT SphereCert.Support Latitude.Kernel SphericalDesigns.VerifiedDot
open Complex (I)
noncomputable section
set_option maxHeartbeats 1500000

def step (k : ℤ) := root 512^(-k)
def angle (k : ℤ) := (k:ℚ)/256

lemma step_eq (k : ℤ) : step k = Complex.exp (-((π*(angle k:ℝ):ℝ):ℂ)*I) := by
  rw [step,← pow_one (root 512^(-k)),← phase_samples]
  unfold phase freq angle
  congr 1;push_cast;ring

lemma step_norm (k : ℤ) : ‖step k‖ = 1 := by
  rw [step_eq,←Complex.ofReal_neg,Complex.norm_exp_ofReal_mul_I]

lemma phase_hold {k : ℤ} (h : |k| ≤ 128) :
    Holds B (phaseCell (angle k)) (step k) := by
  rw [step_eq]
  apply phase_ok
  have q : |(k:ℝ)| ≤ 128 := by exact_mod_cast h
  rw [angle,Rat.cast_div,Rat.cast_intCast,Rat.cast_ofNat,abs_mul,abs_div,abs_of_pos pi_pos,
    abs_of_pos (by norm_num : (0:ℝ)<256)]
  exact (mul_le_mul pi_lt_four.le (show |(k:ℝ)|/256 ≤ 1 by linarith)
    (by positivity) (by norm_num)).trans (by norm_num)

def center (x y : ℤ) : ℂ := ⟨x/10^19,y/10^19⟩
def seed (u : ZBox) (a : ℤ) := |a| ≤ 2^64 ∧ a*10-300 ≤ u.lo ∧ u.hi ≤ a*10+300
instance (u : ZBox) (a : ℤ) : Decidable (seed u a) := by unfold seed;infer_instance

lemma component {u : ZBox} {a : ℤ} {x : ℝ} (s : seed u a) (p : u.Holds B x) :
    |x-a/10^19| ≤ 3/10^18 := by
  have l : (a:ℝ)*10-300 ≤ u.lo := by exact_mod_cast s.2.1
  have h : (u.hi:ℝ) ≤ a*10+300 := by exact_mod_cast s.2.2
  unfold ZBox.Holds at p
  norm_num only [B,precision,Int.cast_natCast,Nat.cast_pow,Nat.cast_ofNat] at p
  rw [abs_le]
  constructor <;> linarith only [l,h,p.1,p.2]

structure Rot where
  a : ℤ
  b : ℤ
  x : ℕ
  y : ℕ

def limb (X : ℕ) := signedLane 160 64 X
def field (X i : ℕ) := collect 160 511 64 i X
def diff (X Y Z : ℕ) (a b : ℤ) := (10:ℤ)^19 * field X 0 -
    (a*field Y 1 + b*field Z 1)

def Pass (k : ℤ) (r : Rot) :=
  seed (phaseCell (angle k)).re r.a ∧ seed (phaseCell (angle k)).im r.b ∧
  limb r.x 511 = 10^19 ∧ limb r.y 511 = 0 ∧
  small 160 511 66 (diff r.x r.x r.y r.a (-r.b)) = true ∧
  small 160 511 66 (diff r.y r.y r.x r.a r.b) = true
instance (k : ℤ) (r : Rot) : Decidable (Pass k r) := by unfold Pass;infer_instance

lemma residual {X Y Z : ℕ} {a b : ℤ} (p : |a| ≤ 2^64) (q : |b| ≤ 2^64)
    (v : small 160 511 66 (diff X Y Z a b) = true)
    {j : ℕ} (h : j < 511) :
    |10^19*limb X j-(a*limb Y (j+1)+b*limb Z (j+1))| ≤ 2^66 := by
  simp only [diff,field,collect_eq (by decide : 64+1 ≤ 160),zsmul,zadd,zsub,add_zero] at v
  refine small_spec (by decide : 66+1 ≤ 160) ?_ v h
  intro i _
  have e := abs_sub ((10:ℤ)^19*signedLane 160 64 X i)
    (a*signedLane 160 64 Y (i+1)+b*signedLane 160 64 Z (i+1))
  refine lt_of_le_of_lt (add_le_add_right e _) ?_
  refine lt_of_le_of_lt (add_le_add_right (add_le_add le_rfl (abs_add_le ..)) _) ?_
  rw [abs_mul,abs_mul,abs_mul,abs_of_pos (show (0:ℤ)<10^19 by positivity)]
  have x := signedLane_bound 160 64 X i
  have y := mul_le_mul p (signedLane_bound 160 64 Y (i+1)) (abs_nonneg _) (by norm_num)
  have z := mul_le_mul q (signedLane_bound 160 64 Z (i+1)) (abs_nonneg _) (by norm_num)
  linarith only [x,y,z]

def Rot.value (r : Rot) (j : ℕ) := center (limb r.x j) (limb r.y j)

lemma initial {k : ℤ} {r : Rot} (p : Pass k r) : r.value 511 = 1 := by
  rw [Rot.value,p.2.2.1,p.2.2.2.1]
  apply Complex.ext <;> norm_num [center]

lemma value_lim (r : Rot) (j : ℕ) : ‖r.value j‖ ≤ 4 := by
  have h (X : ℕ) : |(limb X j:ℝ)/10^19| ≤ 2 := by
    have w : |(limb X j:ℝ)| ≤ 2^64 := by exact_mod_cast signedLane_bound 160 64 X j
    rw [abs_div,abs_of_pos (show (0:ℝ) < 10^19 by positivity),div_le_iff₀ (by positivity)]
    linarith only [w]
  exact (Complex.norm_le_abs_re_add_abs_im _).trans ((add_le_add (h r.x) (h r.y)).trans (by norm_num))

end
end SphericalDesigns.Construction.Transform
