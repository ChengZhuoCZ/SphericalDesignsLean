import SphericalDesigns.Arc.Populations

/-! Integer versions of the near, separate, and staggered rules in
millionths, for taking exact minima on the order and population ranges. -/
namespace SphericalDesigns.Construction.Arc
open Staggered
set_option maxHeartbeats 2200000

def nearInt (q r m : ℕ) : ℤ :=
  if m = r then 600000 else if m = q-r ∨ m = q+r then -3750000
  else -33000000 * (paperPenalty m q:ℤ)

def separateInt (q r m : ℕ) : ℤ :=
  let k := fun (u v : ℤ) => if m = r then u else if m = q-r then -v
    else -4000000*(paperPenalty m q:ℤ)
  if 1000*r ≤ 320*q then k 25000 28000
  else if 1000*r ≤ 380*q then k 12000 13100
  else if 1000*r ≤ 410*q then k 8000 8700
  else if 1000*r ≤ 435*q then k 5300 5800
  else if 1000*r ≤ 450*q then k 3300 3600
  else if 1000*r ≤ 470*q then k 2500 2700
  else 0

def pairInt (d q r m : ℕ) (north diff : Bool) : ℤ :=
  let k := fun (u v w : ℤ) => if m = r ∨ m = q-r then (if diff then -v else u)
    else -w*(paperPenalty m q:ℤ)
  if r ≤ 66 then
    if 17 ≤ d ∧ d ≤ 27 ∧ 41 ≤ r then k 200000 270000 30000000
    else k 320000 588236 10360000
  else if d ≤ 44 then
    if north then k 270000 378000 100000000 else k 135000 160000 100000000
  else if north then k 160000 194000 100000000 else k 82000 91000 100000000

def micro (d q m : ℕ) (e i : Bool) : ℤ :=
  let r := min (m%q) (q-m%q)
  if r = 0 then 0 else if nearRule d q r then nearInt q r m
  else if d = 0 ∨ d = 40 then separateInt q r m else pairInt d q r m (!e) i

noncomputable def channelPrice (d q m : ℕ) (e i : Bool) :=
  if d = 0 ∨ d = 40 then singleWeight d q m else pairWeight d q m (!e) i

lemma nearInt_eq (q r m : ℕ) : (nearInt q r m:ℝ)/10^6 = nearestWeight q r m := by
  unfold nearInt nearestWeight
  split_ifs <;> norm_num <;> ring

lemma separateInt_eq (q r m : ℕ) :
    (separateInt q r m:ℝ)/10^6 =
    match separateRate q r with
    | none => (0:ℝ)
    | some R => if m = r then R.avg else if m = q-r then -R.loss
      else -R.tail*(paperPenalty m q:ℝ) := by
  unfold separateInt separateRate
  dsimp only
  split_ifs <;> norm_num <;> ring

lemma pairInt_eq (d q r m : ℕ) (north diff : Bool) :
    (pairInt d q r m north diff:ℝ)/10^6 =
    let R := pairRate d r north
    if m = r ∨ m = q-r then (if diff then -R.loss else R.avg)
    else -R.tail * (paperPenalty m q:ℝ) := by
  dsimp only [pairInt,pairRate]
  split_ifs <;> norm_num <;> ring

lemma radius_mod {q : ℕ} (p : 0 < q) (m : ℕ) :
    radius q m = min (m%q) (q-m%q) := by
  haveI : NeZero q := ⟨p.ne'⟩
  rw [radius,ZMod.valMinAbs_natAbs_eq_min,ZMod.val_natCast]

theorem micro_eq {q : ℕ} (p : 0 < q) (d m : ℕ) (e i : Bool) :
    (micro d q m e i:ℝ)/10^6 = channelPrice d q m e i := by
  simp only [micro,←radius_mod p,channelPrice,singleWeight,pairWeight]
  by_cases z : radius q m = 0
  · simp [z]
  by_cases t : nearRule d q (radius q m)
  · simp only [if_neg z,if_pos t,ite_self,nearInt_eq]
  simp only [if_neg z,if_neg t]
  split
  · exact separateInt_eq ..
  · exact pairInt_eq ..

end SphericalDesigns.Construction.Arc

