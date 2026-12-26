import SphericalDesigns.Deficit.Cells

/-! Every occurrence of H² in the two large terms is factored out
before the enclosure is formed. This keeps the bound useful even for
the smallest nonzero sample frequency. -/
namespace SphericalDesigns.Construction.Deficit
open Real BoxFFT SphereCert.Support Bridge
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 32768
variable {L n : ℕ} {i : Fin 26}

def secCell := invPosB B cosCell
def unitSixteenth := pad (divPos one 16) (10^13)

lemma sec_ok (big : 1000 ≤ L) : secCell.Holds B (1/cos (1/L/2)) :=
  invPosB_sound bpos (by decide : 0 < cosCell.lo) (cos_ok big)

lemma star_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) :
    unitSixteenth.Holds B (firstMoment L n/(4*quarter L n)-(quarter L n)^2/12) := by
  have u := divPos_sound (by decide : 0 < (16:ℤ)) one_true
  rw [Int.cast_ofNat] at u
  apply pad_holds u
  have l : 1000 ≤ (L:ℝ) := by exact_mod_cast big
  have a := x_close l (by linarith only [(quarter_range g).1] : 0 < quarter L n) (quarter_range g).2
  rw [sub_sub,add_comm ((quarter L n)^2/12)]
  apply (mul_le_mul_of_nonneg_right a (show 0 ≤ (B:ℝ) by exact_mod_cast bpos.le)).trans
  norm_num [B,precision]

def symBox (x : ℚ) := values (divPos (times piCell (rq x)) 6)
def Covers (L n : ℕ) (x : ℝ) (v : ZBox × ZBox) :=
  let t := quarter L n*(1/L)/3
  v.1.Holds B (R (π*x/6) t) ∧ v.2.Holds B (P (π*x/6) t)

lemma covers (g : Counts.Grid L n i) (big : 1000 ≤ L) {x : ℚ} (hx : |(x:ℝ)| ≤ 21/20) :
    Covers L n x (symBox x) := by
  obtain ⟨p,u,y,w⟩ := shifted g big hx
  have h := divPos_sound (by decide : 0 < (6:ℤ)) (mulOut_sound bpos pih (rq_sound x))
  rw [Int.cast_ofNat] at h
  exact valid h p u y w

def front (u : ZBox) :=
  let p := sincCell (divPos (plusB u eCell) 4)
  let q := sincCell (divPos (subB u eCell) 4)
  divPos (times (times p q) secCell) 16

lemma front_ok (big : 1000 ≤ L) {u : ℝ} {c : ZBox} (b : c.Holds B u) :
    (front c).Holds B (sinc ((u+1/L)/4)*sinc ((u-1/L)/4)/(16*cos (1/L/2))) := by
  have h := divPos_sound (by decide : 0 < (4:ℤ)) (plusB_sound b (e_ok big))
  have j := divPos_sound (by decide : 0 < (4:ℤ)) (sub_ok b (e_ok big))
  rw [Int.cast_ofNat] at h j
  convert divPos_sound (by decide : 0 < (16:ℤ))
    (mulOut_sound bpos (mulOut_sound bpos (sinc_ok h) (sinc_ok j)) (sec_ok big)) using 1
  rw [Int.cast_ofNat];ring

def rear (i : Fin 26) (r p : ZBox) :=
  let y := subB (divPos (times secCell p) 18) (divPos r 12)
  subB (times (sq (quarterCell i)) y) (times unitSixteenth r)

lemma rear_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) {r p : ZBox} {R P : ℝ}
    (hr : r.Holds B R) (hp : p.Holds B P) :
    (rear i r p).Holds B
      (quarter L n^2/(18*cos (1/L/2))*P - firstMoment L n/(4*quarter L n)*R) := by
  have u := sub_ok (divPos_sound (by decide : 0 < (18:ℤ)) (mulOut_sound bpos (sec_ok big) hp))
    (divPos_sound (by decide : 0 < (12:ℤ)) hr)
  convert sub_ok (mulOut_sound bpos (sq_ok (quarter_ok g)) u)
    (mulOut_sound bpos (star_ok g big) hr) using 1
  push_cast
  ring

def enclosed (i : Fin 26) (x : ℚ) (v : ZBox × ZBox) :=
  let u := times (ratioCell i) (rq x)
  let d := plusB (front u) (times (twiceCos u) (rear i v.1 v.2))
  times d (times (inverseCell i) (rq x⁻¹))

theorem enclosed_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) (x : ℚ)
    {v : ZBox × ZBox} (h : Covers L n x v) :
    (enclosed i x v).Holds B (val L n x) := by
  have u := mulOut_sound bpos (ratio_ok g) (rq_sound x)
  have f := plusB_sound (front_ok big u)
    (mulOut_sound bpos (tc_ok u) (rear_ok g big h.1 h.2))
  have a := mulOut_sound bpos (inverse_ok g) (rq_sound x⁻¹)
  rw [Rat.cast_inv,one_div,←mul_inv] at a
  rw [val,discr,div_eq_mul_inv]
  exact mulOut_sound bpos f a

end
end SphericalDesigns.Construction.Deficit
