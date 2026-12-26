import SphericalDesigns.Deficit.Bank

/-! The polar source is needed once at each end, so three broad
frequency intervals suffice for this column. -/
namespace SphericalDesigns.Construction.Deficit
open Real BoxFFT SphereCert.Support Bridge
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
variable {L n : ℕ} {i : Fin 26}

def zone (i : Fin 26) : Fin 3 := if i.val < 8 then 0 else if i.val < 16 then 1 else 2
def interval (q : Fin 3) : ZBox :=
  if q.val = 0 then ⟨10576500*10^13,10583070*10^13⟩
  else if q.val = 1 then ⟨10583060*10^13,10589470*10^13⟩
  else ⟨10589460*10^13,10596670*10^13⟩

lemma zones : ∀ i : Fin 26, i.val < 25 →
    narrow (ratioCell i) (interval (zone i)) ∧ 0 < (interval (zone i)).lo := by decide +kernel

lemma zone_ok (g : Counts.Grid L n i) (hi : i.val < 25) :
    (interval (zone i)).Holds B (ratio L n) := by
  have e := (zones i hi).1
  have h := ratio_ok g
  exact ⟨(Int.cast_le.mpr e.1).trans h.1,h.2.trans (Int.cast_le.mpr e.2)⟩

def inv (q : Fin 3) := invPosB B (interval q)
def hc (q : Fin 3) := divPos (times piCell (inv q)) 2

lemma inv_ok (g : Counts.Grid L n i) (hi : i.val < 25) :
    (inv (zone i)).Holds B (1/ratio L n) :=
  invPosB_sound bpos (zones i hi).2 (zone_ok g hi)

lemma hc_ok (g : Counts.Grid L n i) (hi : i.val < 25) :
    (hc (zone i)).Holds B (quarter L n) := by
  convert divPos_sound (by decide : 0 < (2:ℤ)) (mulOut_sound bpos pih (inv_ok g hi)) using 1
  unfold quarter;push_cast;ring

def polarPart (q : Fin 3) (j : ℤ) :=
  let x := pt j
  let v := lookup bank j
  let u := times (interval q) (rq x)
  let y := subB (divPos (times secCell v.2) 18) (divPos v.1 12)
  let z := subB (times (sq (hc q)) y) (times unitSixteenth v.1)
  let d := plusB (front u) (times (twiceCos u) z)
  times d (times (inv q) (rq x⁻¹))

theorem part_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    {j : ℤ} (hj : |j| ≤ 537) :
    (polarPart (zone i) j).Holds B (val L n (pt j)) := by
  have h := valid_at g big bank_ok hj
  have u := mulOut_sound bpos (zone_ok g hi) (rq_sound (pt j))
  have a := mulOut_sound bpos (inv_ok g hi) (rq_sound (pt j)⁻¹)
  rw [Rat.cast_inv,one_div,←mul_inv] at a
  have w := sub_ok (divPos_sound (by decide : 0 < (18:ℤ)) (mulOut_sound bpos (sec_ok big) h.2))
    (divPos_sound (by decide : 0 < (12:ℤ)) h.1)
  have y := sub_ok (mulOut_sound bpos (sq_ok (hc_ok g hi)) w)
    (mulOut_sound bpos (star_ok g big) h.1)
  rw [val,discr,div_eq_mul_inv]
  refine mulOut_sound bpos (plusB_sound (front_ok big u) (mulOut_sound bpos (tc_ok u) ?_)) a
  convert y using 1
  push_cast;ring

end
end SphericalDesigns.Construction.Deficit
