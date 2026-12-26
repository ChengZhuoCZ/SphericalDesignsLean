import SphericalDesigns.Bridge.Identity
import SphericalDesigns.LatitudeTaylorTest
import SphericalDesigns.LatitudeRealProjection

/-! Exact expansion of the moved cloud in exponential tests. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts SphericalDesigns.Polar SphericalDesigns.Mask.Tail Latitude
open Complex (I)
noncomputable section
set_option maxHeartbeats 2000000
variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : Motion.space L n i}

def wave (x : ℝ) : ℂ := Complex.exp (I*(x:ℂ))
lemma wave_add (x y : ℝ) : wave (x+y) = wave x * wave y := by
  rw [wave,Complex.ofReal_add,mul_add,Complex.exp_add];rfl
lemma wave_re (x : ℝ) : (wave x).re = cos x := by simp [wave,Complex.exp_re]
lemma wave_neg (x : ℝ) : wave (-x) = star (wave x) := by
  simp [wave,Complex.star_def,←Complex.exp_conj]

def targetY (d m : ℕ) (x y : ℝ) := (m:ℝ)*varianceInput d m x y
def actualY (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j : ℕ) :=
  targetY (levelN n j) (mass L n i j) (X j) (Y j)

lemma actualY_eq {j : ℕ} (g : Grid L n i) (jn : j < n) (X Y : ℕ → ℝ) :
    actualY L n i X Y j =
    if levelN n j = 0 then ((X j)^2/mass L n i j-(mass L n i j:ℝ)/4)/2 else Y j := by
  have mp : 0 < (mass L n i j:ℝ) := by exact_mod_cast mass_pos g jn
  unfold actualY targetY varianceInput z
  split_ifs <;> field_simp <;> ring

lemma origin (u m x v : ℝ) (p : 0 < m) :
    HasSum (fun b : ℕ => (I*(u:ℂ))^b*((m*originLinear b (x/m) v:ℝ):ℂ))
      ((m:ℂ)*(cos (u/2):ℂ) + I*(u:ℂ)*linFrequency (1/2) u x ((m*v:ℝ):ℂ)) := by
  have hpos : Complex.exp (I*(u:ℂ)*(hR:ℂ)) = (cos (u/2):ℂ)+(sin (u/2):ℂ)*I := by
    rw [show I*(u:ℂ)*(hR:ℂ) = ((u/2:ℝ):ℂ)*I by unfold hR;push_cast;ring,
      Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin]
  have hneg : Complex.exp (I*(u:ℂ)*(-(hR:ℂ))) = (cos (u/2):ℂ)-(sin (u/2):ℂ)*I := by
    rw [show I*(u:ℂ)*(-(hR:ℂ)) = ((-(u/2):ℝ):ℂ)*I by unfold hR;push_cast;ring,
      Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin,Real.cos_neg,Real.sin_neg]
    push_cast;ring
  have h := (origin_generating (I*(u:ℂ)) (x/m) v).mul_left (m:ℂ)
  rw [hpos,hneg] at h
  convert h using 1
  · funext b;push_cast;ring
  · unfold linFrequency
    rw [show (1/2:ℝ)*u=u/2 by ring]
    have pm : (m:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr p.ne'
    push_cast
    field_simp
    <;> ring

def lin (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (u : ℝ) (j : ℕ) : ℂ :=
  (mass L n i j:ℂ)*(cos (u/2):ℂ) +
  I*(u:ℂ)*linFrequency (1/2) u (X j) (actualY L n i X Y j)

theorem expansion (g : Grid L n i) (X Y : ℕ → ℝ) (w : Motion.space L n i)
    (j : Fin n) (u : ℝ) :
    HasSum (fun b : ℕ => (I*(u:ℂ))^b * (source X Y w j b : ℂ))
      ((∑ a : Counts.Group L n i j, wave (u * displacement X Y w ⟨j,a⟩)) - lin L n i X Y u j) := by
  let a := fun t : Counts.Group L n i j => displacement X Y w ⟨j,t⟩
  let m := mass L n i j
  let v := varianceInput (levelN n j) m (X j) (Y j)
  have p : 0 < (m:ℝ) := by exact_mod_cast mass_pos g j.isLt
  have A := hasSum_sum (s:=univ) (f:=fun t b => powSource (a t:ℂ) (I*(u:ℂ)) b)
    (fun t _ => powSource_sum (a t:ℂ) _)
  have h := A.sub (origin u m (X j) v p)
  convert h using 1
  · funext b
    rw [coefficient]
    simp only [linearAt,powSource,mul_pow,z,a,v,m]
    push_cast
    rw [Finset.sum_div,mul_sub,Finset.mul_sum]
    simp only [mul_div_assoc]
  · unfold lin actualY targetY wave
    simp only [Complex.ofReal_mul,mul_assoc,a,v,m,Complex.ofReal_natCast]

end
end SphericalDesigns.Construction.Bridge

