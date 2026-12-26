import SphericalDesigns.Stencil.Types
import SphericalDesigns.AngularMajorant

namespace SphericalDesigns.Construction.Stencil
open Real Transition.Geom Latitude Kernel BoxFFT Bridge
noncomputable section
set_option maxHeartbeats 1200000

def center : ℚ := 1058666/1000000
def gap (a : ℝ) := a - (center:ℝ)
def slope (s : Bool) (x : ℝ) := if s then cos x else -sin x
def jet : ℕ → Trig
  | 0 => wave center
  | 1 => fun s t => t*slope s (center*t)
  | 2 => fun s t => -(t^2/2*wave center s t)
  | _ => fun s t => -(t^3/6*slope s (center*t))

def inc (f g : Trig) (c : ℝ) : Trig := fun s t => f s t+c*g s t
def approx (a : ℝ) := inc (jet 0) (inc (jet 1) (inc (jet 2) (jet 3) (gap a)) (gap a)) (gap a)

lemma gap_bound {L n : ℕ} {i : Fin 26} (g : Counts.Grid L n i) :
    |gap (ratio L n)| ≤ 11/10000 := by
  obtain ⟨l,b,c,h⟩ := g.enclose
  rw [abs_le,gap,ratio]
  norm_num only [center,Rat.cast_div,Rat.cast_ofNat]
  constructor <;> linarith only [l,b,c,h]

lemma sin_error (d : ℝ) : |sin d - (d-d^3/6)| ≤ |d|^5/120 := by
  have p (x : ℝ) (v : 0 ≤ x) : |sin x - (x-x^3/6)| ≤ x^5/120 := by
    rw [abs_of_nonneg (sub_nonneg.mpr (sin_after_cubic v))]
    linarith only [sin_before_quintic v]
  rcases le_total 0 d with h|h
  · rw [abs_of_nonneg h];exact p _ h
  rw [abs_of_nonpos h,← abs_neg,show -(sin d - (d-d^3/6))=sin (-d)-(-d-(-d)^3/6) by rw [sin_neg];ring]
  exact p _ (neg_nonneg.mpr h)

lemma cos_error (d : ℝ) : |cos d - (1-d^2/2)| ≤ |d|^4/24 := by
  have u := cos_before_quartic (abs_nonneg d)
  rw [Real.cos_abs, sq_abs] at u
  rw [abs_of_nonneg (sub_nonneg.mpr Real.one_sub_sq_div_two_le_cos)]
  linarith only [u]

lemma tc_add (s : Bool) (x d : ℝ) :
    tc s (x+d) = tc s x*cos d+slope s x*sin d := by
  cases s <;> simp [tc,slope,cos_add,sin_add] <;> ring

lemma error (s : Bool) (x : ℝ) {d : ℝ} (hd : |d| ≤ 11/10000) :
    |tc s (x+d) - (tc s x*(1-d^2/2)+slope s x*(d-d^3/6))| ≤ 1/10^13 := by
  have p : |tc s x| ≤ 1 := by cases s <;> simp [tc,abs_sin_le_one,abs_cos_le_one]
  have q : |slope s x| ≤ 1 := by cases s <;> simp [slope,abs_sin_le_one,abs_cos_le_one]
  rw [tc_add,add_sub_add_comm,←mul_sub,←mul_sub]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  have v := mul_le_mul p (cos_error d) (abs_nonneg _) zero_le_one
  have w := mul_le_mul q (sin_error d) (abs_nonneg _) zero_le_one
  linarith only [v,w,pow_le_pow_left₀ (abs_nonneg _) hd 4,pow_le_pow_left₀ (abs_nonneg _) hd 5]

lemma accurate {a : ℝ} (h : |gap a| ≤ 11/10000) (s : Bool) {t : ℝ} (ht : |t| ≤ 1) :
    |wave a s t - approx a s t| ≤ 1/10^13 := by
  have u : |gap a*t| ≤ 11/10000 := by
    rw [abs_mul]
    simpa only [mul_one] using mul_le_mul h ht (abs_nonneg _) (by norm_num)
  convert error s ((center:ℝ)*t) u using 3
  · rw [wave,show (center:ℝ)*t+gap a*t=a*t by unfold gap; ring]
  · simp only [approx,inc,jet,wave]
    ring

end
end SphericalDesigns.Construction.Stencil
