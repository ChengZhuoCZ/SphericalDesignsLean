import SphericalDesigns.Moments.Pieces
import SphericalDesigns.VerifiedDot.Down

/-! The two integral components on a common decimal grid. In the
second component the factor 1/(m+1)² is left out. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure Bessel Transition
set_option maxHeartbeats 1750000
set_option exponentiation.threshold 1800

def doubled (t : ℤ) (X i : ℕ) (L : Line) (j : ℕ) :=
  2*rowDigit L.h j - (ze i+ze (col i j))*rowDigit L.a j + zlast t (data X) i (col i j)

def rawTerm (t : ℤ) (X i : ℕ) (L : Line) (e : Bool) (j : ℕ) :=
  if e then 2*rowDigit L.a j else doubled t X i L j

def rawRow (t : ℤ) (X i : ℕ) (L : Line) (e : Bool) :=
  let n := width i+1
  let A := fields n L.a 0
  if e then 2*A else
    2*fields n L.h 0 - (ze i*A + mulEigen n i A) + lp n t X i i

def multiplier : ℤ := 2^560/(4*10^67*1001^2)
def output (t : ℤ) (X i : ℕ) (L : Line) (e : Bool) (j : ℕ) :=
  multiplier * (rawTerm t X i L e j / 2^560)
def row (t : ℤ) (X i : ℕ) (L : Line) (e : Bool) :=
  multiplier * down 768 (width i+1) 190 560 (rawRow t X i L e)

variable {i j : ℕ} {t : ℤ} {r : Fin 4} {f : ℕ → Lines}

lemma inside_row (h : i ≤ 2160) : j < width i+1 ↔ col i j ≤ 2160 := by
  unfold width col;omega

lemma rawTerm_bound (u : |t| ≤ 2000000) (l : col i j ≤ 2160) (X : ℕ) (L : Line) (e : Bool) :
    |rawTerm t X i L e j| < 2^750 := by
  have z : i ≤ 2162 := by unfold col at l;omega
  have y : col i j ≤ 2162 := by omega
  have p : |(2:ℤ)| ≤ 2 := by norm_num
  unfold rawTerm
  split
  · exact (times p (rowDigit_bound ..)).trans_lt (by norm_num)
  · exact (addb (subb (times p (rowDigit_bound L.h j)) (times
      (addb (ze_bound z) (ze_bound y)) (rowDigit_bound L.a j)))
      (zlast_bound u z y X)).trans_lt (by norm_num)

lemma rawRow_eq (h : i ≤ 2160) (t : ℤ) (X : ℕ) (L : Line) (e : Bool) :
    rawRow t X i L e = zword 768 (width i+1) (rawTerm t X i L e) := by
  have v : width i+1 ≤ 1081 := by have := width_le i;omega
  have p (j) (_ : j < width i+1) : |rowDigit L.a (j+0)| ≤ 2^730 :=
    (rowDigit_bound ..).trans (by norm_num)
  cases e
  · unfold rawRow
    simp only [Bool.false_eq_true,if_false]
    rw [fields_eq,fields_eq,mulEigen_eq v (by omega) p,lp_eq v,zsmul,zsmul,zadd,zsub,zadd]
    apply zcongr
    intro j _
    simp only [add_zero,rawTerm,Bool.false_eq_true,if_false,doubled]
    ring
  · simp only [rawRow,if_true,fields_eq,zsmul,add_zero]
    rfl

theorem row_eq (h : i ≤ 2160) (u : |t| ≤ 2000000) (X : ℕ) (L : Line) (e : Bool) :
    row t X i L e = zword 768 (width i+1) (output t X i L e) := by
  have hb (j) (v : j < width i+1) :=
    rawTerm_bound u ((inside_row h).mp v) X L e
  rw [row,rawRow_eq h,down_eq (K:=768) (p:=190) (d:=560) (by decide) hb,zsmul]
  rfl

noncomputable section
def exactPart (T : ℝ) (e : Bool) (i k : ℕ) :=
  (if e then I 1 i k (B*T) else U i k (B*T))/B^2

def proposal (r : Fin 4) (l : Lines) (e : Bool) (i j : ℕ) :=
  if e then read (tab l Line.a) i j
  else derivative (B*(τ r:ℝ)) (readZ (data (source r))) (read (tab l Line.a))
    (read (tab l Line.h)) i j

lemma raw_real (r : Fin 4) (l : Lines) (e : Bool) (i j : ℕ) :
    (rawTerm (point r) (source r) i (l i) e j:ℝ) = 2*R * proposal r l e i j := by
  cases e
  · simp only [rawTerm,Bool.false_eq_true,if_false,proposal,doubled]
    push_cast
    rw [ze_real,ze_real,zlast_real,base_eq]
    unfold derivative read tab R
    ring
  · simp only [rawTerm,if_true,proposal]
    push_cast
    unfold read tab R
    ring

end
end SphericalDesigns.Construction.Moments
