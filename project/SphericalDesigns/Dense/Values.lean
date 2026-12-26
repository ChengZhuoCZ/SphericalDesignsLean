import SphericalDesigns.Dense.Rotation
import SphericalDesigns.Dense.Strips

/-! Functions of the actual latitude in the real parity basis. The
meridian column has its sign reversed for the entire even class.
The sign drops out of every squared linear form. -/
namespace SphericalDesigns.Dense
open Real
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

def waveF (p : ℕ) (θ : ℝ) (j : ℕ) :=
  if p = 0 then cos (freq p j*θ) else sin (freq p j*θ)
def waveV (p : ℕ) (θ : ℝ) (j : ℕ) :=
  if p = 0 then sin (freq p j*θ) else cos (freq p j*θ)

def Beam.constAt (a : Beam) (f : ℝ → ℝ) := if a.x = 0 then 0 else f a.angle
def Beam.f0 (a : Beam) (p j : ℕ) := a.constAt fun θ => waveF p θ j
def Beam.v0 (a : Beam) (p j : ℕ) := a.constAt fun θ => freq p j * waveV p θ j
def Beam.h0 (a : Beam) (p j : ℕ) := a.constAt fun θ => waveF p θ j / sin θ

variable {a b : Beam} {d L q p j : ℕ}

lemma mul_bound {x y X Y : ℝ} (p : |x| ≤ X) (q : |y| ≤ Y) : |x*y| ≤ X*Y := by
  rw [abs_mul];exact mul_le_mul p q (abs_nonneg _) ((abs_nonneg _).trans p)

lemma add_bound {x y X Y : ℝ} (p : |x| ≤ X) (q : |y| ≤ Y) : |x+y| ≤ X+Y :=
  (abs_add_le ..).trans (add_le_add p q)
lemma sub_bound {x y X Y : ℝ} (p : |x| ≤ X) (q : |y| ≤ Y) : |x-y| ≤ X+Y :=
  (abs_sub ..).trans (add_le_add p q)

lemma freq_small (r : p ≤ 1) (w : d ≤ 512) (m : j < d) : |freq p j| ≤ 1024 := by
  unfold freq
  exact_mod_cast (by exact frequency_int r m w :
    |2*(j:ℤ)+p| ≤ 1024)

lemma waveF_le (p : ℕ) (θ : ℝ) (j : ℕ) : |waveF p θ j| ≤ 1 := by
  unfold waveF;split;exact abs_cos_le_one _;exact abs_sin_le_one _
lemma waveV_le (p : ℕ) (θ : ℝ) (j : ℕ) : |waveV p θ j| ≤ 1 := by
  unfold waveV;split;exact abs_sin_le_one _;exact abs_cos_le_one _

lemma Foot.apply (f : Foot L q a) (g : ℝ → ℝ) : a.constAt g = g a.angle :=
  if_neg f.x0.ne'

lemma Valid.caps (u : Valid d p a) (r : p ≤ 1) (w : d ≤ 512) (m : j < d) :
    |a.f0 p j| ≤ 1 ∧ |a.v0 p j| ≤ 1024 ∧ |a.h0 p j| ≤ 512 := by
  rcases u with rfl|⟨_,_,f,_⟩
  · norm_num [Beam.f0,Beam.v0,Beam.h0,Beam.constAt,dark]
  simp only [Beam.f0,Beam.v0,Beam.h0,f.apply]
  refine ⟨waveF_le ..,(mul_bound (freq_small r w m) (waveV_le ..)).trans (by norm_num),?_⟩
  rw [abs_div,abs_of_pos f.sin_pos,div_le_iff₀ f.sin_pos]
  linarith only [waveF_le p a.angle j,f.sin_low]

lemma Wave.trig (h : Wave d p a) (r : p ≤ 1) (f : Foot L q a) (w : d ≤ 512)
    (m : j < d) :
    |(a.f d p j:ℝ)/Z - waveF p a.angle j| ≤ 2/10^27 ∧
    |(a.v d p j:ℝ)/Z - waveV p a.angle j| ≤ 2/10^27 := by
  have x := (Complex.abs_re_le_norm _).trans (h.close r f w m)
  have y := (Complex.abs_im_le_norm _).trans (h.close r f w m)
  simp only [Complex.sub_re,Complex.sub_im,spin,Beam.value,unitPair,Beam.R,Beam.I] at x y
  unfold Beam.f Beam.v Beam.F Beam.V waveF waveV
  split_ifs
  · exact ⟨x,y⟩
  · exact ⟨y,x⟩

lemma Valid.accuracy (u : Valid d p a) (r : p ≤ 1) (w : d ≤ 512) (m : j < d) :
    |(a.f d p j:ℝ)/Z-a.f0 p j| ≤ 2/10^27 ∧
    |freq p j*((a.v d p j:ℝ)/Z)-a.v0 p j| ≤ 21/10^25 ∧
    |(a.h d p j:ℝ)/Z^2-a.h0 p j| ≤ 7/10^25 := by
  rcases u with rfl|⟨_,_,f,h⟩
  · norm_num [Beam.f0,Beam.v0,Beam.h0,Beam.constAt,dark,Beam.f,Beam.v,Beam.h,
      Beam.F,Beam.V,Beam.C,Beam.S,code_null d 111 j m (by decide)]
  simp only [Beam.f0,Beam.v0,Beam.h0,f.apply]
  obtain ⟨x,y⟩ := h.trig r f w m
  refine ⟨x,?_,?_⟩
  · rw [←mul_sub]
    exact (mul_bound (freq_small r w m) y).trans (by norm_num)
  · have e :
        (a.h d p j:ℝ)/Z^2-waveF p a.angle j/sin a.angle =
          (a.inv/Z)*((a.f d p j:ℝ)/Z-waveF p a.angle j)+
          ((a.inv-Z/sin a.angle)/Z)*waveF p a.angle j := by
      have := f.sin_pos
      unfold Beam.h
      push_cast
      field_simp;ring
    have g : |(a.inv:ℝ)/Z| ≤ 256 := by
      rw [abs_div,abs_of_pos Zpos,div_le_iff₀ Zpos];exact f.inv_bound
    have t : |((a.inv:ℝ)-Z/sin a.angle)/Z| ≤ 2^27/Z := by
      rw [abs_div,abs_of_pos Zpos];exact div_le_div_of_nonneg_right f.inv_error Zpos.le
    rw [e]
    exact (add_bound (mul_bound g x) (mul_bound t (waveF_le ..))).trans (by norm_num [Z])

end
end SphericalDesigns.Dense
