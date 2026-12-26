import SphericalDesigns.VerifiedDot.Reverse
import SphericalDesigns.Multipliers.Real

/-! Test vectors on a window of 256 sites, counted from either end.
Index u of a packed vector corresponds to local position 127-u. -/
namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

inductive Goal where
  | exterior (s : Bool) (p : Fin 128)
  | pulse
  | inner (s : Bool) (p : Fin 128)
deriving DecidableEq

structure Row where
  y : ℕ
  x : ℕ
  t : ℤ

def Row.word (q : Row) (s : Bool) := if s then q.x else q.y
def Row.ext (q : Row) (s : Bool) (p : ℕ) := signedLane 160 48 (q.word s) p

def unit (t : ℤ) (i j : ℕ) : ℤ := if i = j then t else 0
def power (t : ℤ) (i : ℕ) := t * (2^160)^i
lemma pack_unit (t : ℤ) {i n : ℕ} (u : i < n) :
    power t i = zword 160 n (unit t i) := by
  rw [zword,sum_eq_single_of_mem i (mem_range.mpr u)]
  · simp [unit,power]
  · intro j _ h
    simp [unit,Ne.symm h]

def aim (g : Goal) (s : Bool) (u : ℕ) : ℤ :=
  match g with
  | .inner b p => if b=s then unit (10^10) (127-p.val) u else 0
  | _ => 0

def aimWord (g : Goal) (s : Bool) : ℤ :=
  match g with
  | .inner b p => if b=s then power (10^10) (127-p.val) else 0
  | _ => 0

lemma aim_eq (g : Goal) (s : Bool) :
    aimWord g s = zword 160 128 (aim g s) := by
  cases g with
  | exterior _ _ | pulse => simp [aim,aimWord,zword]
  | inner b p =>
    by_cases h : b=s
    · simp only [aimWord,if_pos h]; unfold aim; simpa only [if_pos h] using (pack_unit (10^10) (i:=127-p.val) (n:=128) (by omega))
    · simp [aim,aimWord,zword,h]

def front (q : Row) (g : Goal) (s : Bool) (u : ℕ) :=
  aim g s u + unit (if s then 0 else q.t) 127 u

def frontWord (q : Row) (g : Goal) (s : Bool) :=
  aimWord g s + power (if s then 0 else q.t) 127

def vec (q : Row) (g : Goal) (s : Bool) (u : ℕ) :=
  if u < 128 then front q g s u else q.ext s (u-128)

def vectorWord (q : Row) (g : Goal) (s : Bool) :=
  frontWord q g s + (2:ℤ)^(160*128) * collect 160 128 48 0 (q.word s)

lemma zappend (K n m : ℕ) (f : ℕ → ℤ) :
    zword K (n+m) f = zword K n f + 2^(K*n) * zword K m (fun i => f (n+i)) := by
  simp only [zword,sum_range_add,mul_sum,pow_add,pow_mul]
  exact congrArg (_+·) (sum_congr rfl fun i _ => by ring)

lemma vector_eq (q : Row) (g : Goal) (s : Bool) :
    vectorWord q g s = zword 160 256 (vec q g s) := by
  rw [vectorWord,frontWord,aim_eq,pack_unit _ (by decide : 127 < 128),zadd,
    collect_eq (by decide : 48+1 ≤ 160),show 256=128+128 by rfl,zappend]
  refine congrArg₂ (·+·) ?_ ?_
  · exact zcongr fun i u => by rw [vec,if_pos u];rfl
  · refine congrArg (_ * ·) (zcongr ?_)
    intro i _
    simp [vec,Row.ext]

def Safe (q : Row) := |q.t| ≤ 2^48
instance (q : Row) : Decidable (Safe q) := by unfold Safe;infer_instance

lemma aim_le (g : Goal) (s : Bool) (i : ℕ) : |aim g s i| ≤ 10^10 := by
  cases g <;> simp only [aim,unit] <;> (try split_ifs) <;> norm_num

lemma vec_lt {q : Row} (hq : Safe q) (g : Goal) (s : Bool) (i : ℕ) :
    |vec q g s i| < 2^49 := by
  rw [vec]
  split
  · apply (abs_add_le ..).trans_lt
    have z := aim_le g s i
    unfold Safe at hq
    unfold unit; split_ifs <;> (try rw [abs_zero]) <;> omega
  · exact (signedLane_bound ..).trans_lt (by norm_num)

end SphericalDesigns.Construction.Projector
