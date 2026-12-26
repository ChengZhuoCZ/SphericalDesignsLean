import SphericalDesigns.Arc.Rates

/-! Exact lower coefficient on an interval of positive physical orders.
All decisions in the table use integers. The far field shortcut is
proved using the modular radius, including the stricter level-one rule. -/
namespace SphericalDesigns.Construction.Arc
open Real Low Staggered
set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

def scan (f : ℕ → ℤ) (a : ℕ) : ℕ → ℤ
  | 0 => 1000000
  | k+1 => min (scan f a k) (f (a+k))

def least (a h d : ℕ) (e i : Bool) :=
  if 2 ≤ d ∧ 100*h ≤ 22*qLo d then (600000:ℤ) else
  scan (fun j => scan (fun q => micro d q j e i) (qLo d) (qHi d+1-qLo d)) a (h+1-a)

def shareQ (r : Fin 4) (d : ℕ) : ℚ :=
  (if r.val < 3 then 40/100 else 18/100) * min 1 ((((endAt r-d:ℕ):ℚ)/15)^6)

def boundPrice (d : ℕ) := 100 * (max 1 (310/qLo d))^2

def coeff (r : Fin 4) (a h d : ℕ) (e i : Bool) : ℚ :=
  let y := if d < start r then (least a h d e i:ℚ)/10^6 else shareQ r d
  max (-(boundPrice d:ℚ)) (min 1 y)

noncomputable def unitPrice (r : Fin 4) (d q m : ℕ) (e i : Bool) :=
  if d < start r then channelPrice d q m e i else share r d

variable {a h d q m k : ℕ} {r : Fin 4} {e i : Bool}

lemma scan_le (f : ℕ → ℤ) (l : a ≤ m) (u : m < a+k) : scan f a k ≤ f m := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [scan]
    by_cases w : m = a+k
    · rw [w];exact min_le_right _ _
    · exact min_le_of_left_le (ih (by omega))

lemma near_price (p : 0 < m) (z : 2 ≤ d) (t : 100*m ≤ 22*q) :
    channelPrice d q m e i = 600000/10^6 := by
  have g : 0 < q := by omega
  have x : radius q m = m := (radius_small g (by omega)).trans (min_eq_left (by omega))
  have nr : nearRule d q m := Or.inr (by rw [if_neg (by omega : d ≠ 1)];exact t)
  simp only [channelPrice,singleWeight,pairWeight,x,if_neg p.ne',if_pos nr,ite_self,
    nearestWeight]
  norm_num

lemma least_le (p : 0 < q) (mp : 0 < m) (l : a ≤ m) (u : m ≤ h)
    (low : qLo d ≤ q) (up : q ≤ qHi d) :
    (least a h d e i:ℝ)/10^6 ≤ channelPrice d q m e i := by
  unfold least
  split
  · next hv =>
    rw [near_price mp hv.1 (by omega)]
    norm_num
  · rw [←micro_eq p]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    apply Int.cast_le.mpr
    exact (scan_le _ l (by omega : m < a+(h+1-a))).trans (scan_le _ low (by omega))

lemma shareQ_cast (r : Fin 4) (d : ℕ) : (shareQ r d:ℝ) = share r d := by
  unfold share shareQ;split <;> push_cast <;> rfl

lemma penalty_le (low : qLo d ≤ q) (p : 0 < qLo d) (mu : m ≤ 310) :
    100*paperPenalty m q ≤ boundPrice d := by
  have qp := p.trans_le low
  have k := Nat.div_mul_le_self (2*m+q) (2*q)
  change Staggered.rounded m q * (2*q) ≤ 2*m+q at k
  have b : (Staggered.rounded m q-1)*qLo d ≤ 310 := by
    apply le_trans (Nat.mul_le_mul_left _ low)
    rw [Nat.sub_mul,one_mul]
    have u : Staggered.rounded m q*q ≤ m+q := by nlinarith only [k]
    omega
  have v : Staggered.rounded m q-1 ≤ 310/qLo d := (Nat.le_div_iff_mul_le p).mpr b
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (max_le_max_left 1 v) _)

lemma price_floor (low : qLo d ≤ q) (p : 0 < qLo d) (mu : m ≤ 310) :
    -(boundPrice d:ℝ) ≤ unitPrice r d q m e i := by
  have t : 100*(paperPenalty m q:ℝ) ≤ (boundPrice d:ℝ) := by exact_mod_cast penalty_le low p mu
  unfold unitPrice channelPrice
  split_ifs
  · linarith only [t,single_loss (p.trans_le low) d m]
  · linarith only [t,pair_loss d q m (!e) i]
  · have sp : 0 ≤ share r d := by
      unfold share
      exact mul_nonneg (by split <;> norm_num) (le_min zero_le_one (by positivity))
    exact le_trans (neg_nonpos.mpr (Nat.cast_nonneg _)) sp

lemma coeff_le (p : 0 < qLo d) (mp : 0 < m) (mu : m ≤ 310)
    (l : a ≤ m) (u : m ≤ h) (low : qLo d ≤ q) (up : q ≤ qHi d) :
    (coeff r a h d e i:ℝ) ≤ unitPrice r d q m e i := by
  unfold coeff
  push_cast
  refine max_le (price_floor low p mu) (min_le_of_right_le ?_)
  unfold unitPrice
  split
  · push_cast
    exact least_le (p.trans_le low) mp l u low up
  · exact (shareQ_cast r d).le

lemma coeff_abs (r : Fin 4) (a h d : ℕ) (e i : Bool) :
    |(coeff r a h d e i:ℝ)| ≤ boundPrice d := by
  have v : (1:ℝ) ≤ boundPrice d := by
    exact_mod_cast (show 1 ≤ boundPrice d from Nat.succ_le_iff.mpr (by
      unfold boundPrice;exact Nat.mul_pos (by decide) (pow_pos (by omega) _)))
  unfold coeff;push_cast
  exact abs_le.mpr ⟨le_max_left _ _,max_le (by linarith only [v]) ((min_le_left ..).trans v)⟩

end SphericalDesigns.Construction.Arc

