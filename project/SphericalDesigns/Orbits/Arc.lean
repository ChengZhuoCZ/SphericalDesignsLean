import SphericalDesigns.Orbits.Modes
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-! An even rotation group gives polynomial latitude factors. Mirrored
arc pairs give the Chebyshev recursion, including the two fixed walls. -/
namespace SphericalDesigns.Orbits
open Real Finset Polar
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 600000

def copies (pair : Bool) : ℕ := if pair then 2 else 1
def side (j : ℕ) (v : ℝ) := if j = 0 then v else -v

def cheb (v : ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => v
  | r+2 => 2*v*cheb v (r+1) - cheb v r

lemma cheb_angle {v : ℝ} (hv : |v| ≤ 1) (r : ℕ) :
    cheb v r = cos ((r:ℝ)*arccos v) := by
  have cv := cos_arccos (abs_le.mp hv).1 (abs_le.mp hv).2
  induction r using Nat.twoStepInduction with
  | zero => simp [cheb]
  | one => simp [cheb,cv]
  | more r h0 h1 =>
    rw [cheb,h0,h1]
    have h := Real.cos_add_cos (((r+2:ℕ):ℝ)*arccos v) ((r:ℝ)*arccos v)
    rw [show (((r+2:ℕ):ℝ)*arccos v+(r:ℝ)*arccos v)/2 = ((r+1:ℕ):ℝ)*arccos v by
          push_cast; ring,
        show (((r+2:ℕ):ℝ)*arccos v-(r:ℝ)*arccos v)/2 = arccos v by push_cast; ring,cv] at h
    linarith only [h]

def ValidArc (free : Bool) (v : ℝ) : Prop :=
  if free then |v| < 1 else |v| = 1

lemma ValidArc.bound {free : Bool} {v : ℝ} (h : ValidArc free v) : |v| ≤ 1 := by
  unfold ValidArc at h
  split at h
  · exact h.le
  · exact h.le

def turn (a : ℝ) : ℂ := Complex.exp ((a:ℂ)*Complex.I)

lemma turn_re (a : ℝ) : (turn a).re = cos a := by
  rw [turn,Complex.exp_mul_I,← Complex.ofReal_cos,← Complex.ofReal_sin]
  simp only [Complex.add_re,Complex.mul_re,Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,
    Complex.ofReal_re,Complex.ofReal_im] <;> ring
lemma turn_im (a : ℝ) : (turn a).im = sin a := by
  rw [turn,Complex.exp_mul_I,← Complex.ofReal_cos,← Complex.ofReal_sin]
  simp only [Complex.add_re,Complex.mul_re,Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,
    Complex.ofReal_re,Complex.ofReal_im] <;> ring

lemma turn_pow (a : ℝ) (r : ℕ) : turn a ^ r = turn (r*a) := by
  unfold turn
  rw [← Complex.exp_nat_mul]
  push_cast
  rw [mul_assoc]

lemma turn_neg (a : ℝ) : turn (-a) = conj (turn a) := by
  apply Complex.ext <;> simp [turn_re,turn_im]

lemma turns {free : Bool} {v : ℝ} (hv : ValidArc free v) (r : ℕ) :
    ∑ j : Fin (copies free), turn (side j (arccos v)) ^ r =
      (copies free:ℂ)*(cheb v r:ℂ) := by
  rw [cheb_angle hv.bound]
  cases free with
  | false =>
    have e : |v| = 1 := hv
    have sq : v^2 = 1 := by rw [← sq_abs,e,one_pow]
    have z : turn (arccos v) = (v:ℂ) := by
      apply Complex.ext
      · exact (turn_re _).trans (cos_arccos (abs_le.mp hv.bound).1 (abs_le.mp hv.bound).2)
      · simp [turn_im,sin_arccos,sq]
    have h : (turn ((r:ℝ)*arccos v)).im = 0 := by rw [← turn_pow,z,← Complex.ofReal_pow]; rfl
    change (∑ j : Fin 1, turn (side j (arccos v)) ^ r) = (1:ℕ) * (_:ℂ)
    rw [Fin.sum_univ_one,Nat.cast_one,one_mul]
    change turn (arccos v) ^ r = _
    rw [turn_pow]
    apply Complex.ext
    · exact turn_re _
    · exact h
  | true =>
    change (∑ j : Fin 2, turn (side j (arccos v)) ^ r) = (2:ℕ) * (_:ℂ)
    rw [Fin.sum_univ_two]
    change turn (arccos v)^r + turn (-arccos v)^r = _
    rw [turn_neg,← map_pow,turn_pow,Nat.cast_ofNat,two_mul]
    apply Complex.ext <;> simp only [Complex.add_re,Complex.add_im,Complex.conj_re,Complex.conj_im,
      Complex.ofReal_re,Complex.ofReal_im,turn_re,add_neg_cancel,add_zero]

lemma side_sq (j : ℕ) (v : ℝ) : side j v ^ 2 = v^2 := by
  unfold side
  split <;> ring

lemma side_abs (j : ℕ) (v : ℝ) : |side j v| = |v| := by
  unfold side
  split <;> simp

lemma side_cos (j : ℕ) (v : ℝ) : cos (side j v) = cos v := by
  unfold side
  split <;> simp

lemma side_inj {pair : Bool} {x : ℝ} {u v : Fin (copies pair)}
    (nz : pair = true → x ≠ 0) (e : side u x = side v x) : u = v := by
  cases pair
  · exact Subsingleton.elim (α:=Fin 1) u v
  · have h := nz rfl
    change Fin 2 at u v
    fin_cases u <;> fin_cases v <;> first | rfl | simp [side] at e; exfalso; apply h; linarith

/-- For a given vertical coordinate z, a rotation by 2π/(2b) preserves
the complex (2b)-th horizontal power. Its real part records v. -/
def base (b : ℕ) (z v : ℝ) (a : ℕ) : Sphere2 :=
  latlon (arccos z) (side a (arccos v)/(2*b))

def point (b : ℕ) (z v : ℝ) (a j : ℕ) : Sphere2 := onRing (2*b) (base b z v a) j

lemma point_z (b a j : ℕ) (v : ℝ) {z : ℝ} (hz : |z| < 1) :
    coord 2 (point b z v a j) = (z:ℂ) := by
  rw [point,onRing_z]
  change ((cos (arccos z) : ℝ):ℂ) = _
  rw [cos_arccos (abs_le.mp hz.le).1 (abs_le.mp hz.le).2]

lemma one_sub_sq {v : ℝ} (h : |v| < 1) : 0 < 1-v^2 := by
  have hh := pow_lt_pow_left₀ h (abs_nonneg _) (by decide : 2 ≠ 0)
  simpa using (sub_pos.mpr hh)

lemma base_power {b : ℕ} (bp : 0 < b) (a : ℕ) (v : ℝ) {z : ℝ} (hz : |z| < 1) :
    plus (base b z v a) ^ (2*b) =
      (((1-z^2)^b:ℝ):ℂ) * turn (side a (arccos v)) := by
  rw [base,plus_latlon,mul_pow,pow_mul,← Complex.ofReal_pow,sin_arccos,
    Real.sq_sqrt (one_sub_sq hz).le,Complex.ofReal_pow]
  change _ * turn (side a (arccos v) / (2*b)) ^ (2*b) = _
  rw [turn_pow,Nat.cast_mul,Nat.cast_ofNat,mul_div_cancel₀ _ (by positivity)]

lemma horizontal {b : ℕ} (bp : 0 < b) (a j : ℕ) (v : ℝ) {z : ℝ} (hz : |z| < 1) :
    plus (point b z v a j) ^ (2*b) =
      (((1-z^2)^b:ℝ):ℂ) * turn (side a (arccos v)) := by
  have root : rootUnity (2*b) ^ (2*b) = 1 :=
    (Complex.isPrimitiveRoot_exp (2*b) (by omega)).pow_eq_one
  rw [point,onRing_plus,mul_pow,← pow_mul,mul_comm j,pow_mul,root,one_pow,one_mul,base_power bp _ _ hz]

lemma base_nonzero {b : ℕ} (bp : 0 < b) (a : ℕ) (v : ℝ) {z : ℝ} (hz : |z| < 1) :
    plus (base b z v a) ≠ 0 := by
  intro e
  have h := base_power bp a v hz
  rw [e,zero_pow (by omega)] at h
  exact (mul_ne_zero (Complex.ofReal_ne_zero.mpr (pow_pos (one_sub_sq hz) b).ne')
    (Complex.exp_ne_zero _)) h.symm

end
end SphericalDesigns.Orbits
