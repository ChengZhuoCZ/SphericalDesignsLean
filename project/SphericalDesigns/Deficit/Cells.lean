import SphericalDesigns.Deficit.Scan
import SphericalDesigns.Deficit.Evaluation
import SphericalDesigns.LatitudeExteriorGrid

namespace SphericalDesigns.Construction.Deficit
open Real Finset BoxFFT SphereCert.Support Bridge
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 32768

variable {L n : ℕ} {i : Fin 26} {x : ℝ} {a : ZBox}

def ratioCell (i : Fin 26) : ZBox := ⟨Counts.lower i*10^13,Counts.upper i*10^13⟩
def inverseCell (i : Fin 26) := invPosB B (ratioCell i)
def quarterCell (i : Fin 26) := divPos (mulOut B piCell (inverseCell i)) 2
def eCell : ZBox := ⟨0,10^17⟩
def cosCell : ZBox := ⟨B-12500000000000,B⟩
def sq (a : ZBox) := mulOut B a a
def times (a b : ZBox) := mulOut B a b

lemma ratio_ok (g : Counts.Grid L n i) : (ratioCell i).Holds B (ratio L n) := by
  obtain ⟨_,b,c,_⟩ := g.enclose
  push_cast at b c
  norm_num [ratioCell,ZBox.Holds,B,precision,ratio]
  constructor <;> linarith only [b,c]

lemma inverse_ok (g : Counts.Grid L n i) : (inverseCell i).Holds B (1/ratio L n) := by
  have h : 0 < (ratioCell i).lo := by
    have := (Counts.rows_checked i).2.2.2.2.1
    change 0 < Counts.lower i * 10^13
    positivity
  exact invPosB_sound bpos h (ratio_ok g)

lemma quarter_ok (g : Counts.Grid L n i) : (quarterCell i).Holds B (quarter L n) := by
  convert divPos_sound (by decide : 0 < (2:ℤ)) (mulOut_sound bpos pih (inverse_ok g)) using 1
  unfold quarter;push_cast;ring

lemma e_ok (big : 1000 ≤ L) : eCell.Holds B (1/L:ℝ) := by
  obtain ⟨p,u⟩ := tiny big
  norm_num [eCell,ZBox.Holds,B,precision]
  rw [one_div] at u
  linarith only [u]

lemma cos_ok (big : 1000 ≤ L) : cosCell.Holds B (cos (1/L/2)) := by
  obtain ⟨l,u⟩ := cosine_half (tiny big).1 (tiny big).2
  simp only [one_div] at l u
  norm_num [cosCell,ZBox.Holds,B,precision]
  constructor <;> linarith only [l,u]

lemma sq_ok (hx : a.Holds B x) : (sq a).Holds B (x^2) := by
  rw [sq,pow_two]
  exact mulOut_sound bpos hx hx

lemma one_true : one.Holds B 1 := by simp [one,ZBox.Holds]

lemma sinc_est (x : ℝ) : |sinc x - (1-x^2/6)| ≤ x^4/120 := by
  have a (y : ℝ) (yp : 0 < y) : |sinc y-(1-y^2/6)| ≤ y^4/120 := by
    rw [sinc_of_ne_zero yp.ne',←abs_neg,show -(sin y/y-(1-y^2/6)) = 1-sin y/y-y^2/6 by ring]
    exact small_sinc yp
  rcases lt_trichotomy 0 x with h|h|h
  · exact a x h
  · subst x;norm_num
  · simpa only [sinc_neg,neg_sq,show (-x)^4 = x^4 by ring] using a (-x) (neg_pos.mpr h)

def sincCell (a : ZBox) : ZBox :=
  let y := sq a
  pad (subB one (divPos y 6)) (divPos (sq y) 120).hi

lemma sinc_ok (h : a.Holds B x) : (sincCell a).Holds B (sinc x) := by
  have v := divPos_sound (by decide : 0 < (6:ℤ)) (sq_ok h)
  have w := divPos_sound (by decide : 0 < (120:ℤ)) (sq_ok (sq_ok h))
  rw [Int.cast_ofNat] at v w
  apply pad_holds (sub_ok one_true v)
  have b : 0 < (B:ℝ) := by exact_mod_cast bpos
  refine (mul_le_mul_of_nonneg_right (sinc_est x) b.le).trans ?_
  rw [mul_comm, show x^4 = (x^2)^2 by ring]
  exact w.2

def twiceCos (a : ZBox) : ZBox :=
  let v := divPos a 4
  subB one (intMulB (sq (times v (sincCell v))) 2)

lemma tc_ok (h : a.Holds B x) : (twiceCos a).Holds B (cos (x/2)) := by
  have v := divPos_sound (by decide : 0 < (4:ℤ)) h
  rw [Int.cast_ofNat] at v
  have j := mulOut_sound bpos v (sinc_ok v)
  have e : x/4*sinc (x/4) = sin (x/4) := by
    by_cases hn : x/4 = 0
    · simp [hn]
    rw [sinc_of_ne_zero hn,mul_div_cancel₀ _ hn]
  rw [e] at j
  convert sub_ok one_true (intMulB_sound 2 (sq_ok j)) using 1
  rw [Int.cast_ofNat, show x/2 = 2*(x/4) by ring,Real.cos_two_mul']
  linarith only [sin_sq_add_cos_sq (x/4)]

def xCell (i : Fin 26) :=
  pad (plusB (divPos one 16) (divPos (sq (quarterCell i)) 12)) (10^13)

lemma x_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) :
    (xCell i).Holds B (firstMoment L n/(4*quarter L n)) := by
  have u := plusB_sound (divPos_sound (by decide : 0 < (16:ℤ)) one_true)
    (divPos_sound (by decide : 0 < (12:ℤ)) (sq_ok (quarter_ok g)))
  push_cast at u
  apply pad_holds u
  have l : 1000 ≤ (L:ℝ) := by exact_mod_cast big
  have a := x_close l (by linarith only [(quarter_range g).1] : 0 < quarter L n) (quarter_range g).2
  rw [one_div (L:ℝ)] at a
  norm_num [firstMoment,B,precision]
  linarith only [a]

end
end SphericalDesigns.Construction.Deficit
