import SphericalDesigns.Window.Cut
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

open Forcing (axis srcSign axis_abs src_abs src_sq)
def width (n k : ℕ) := if k=0 then n-1 else if 16 ≤ k then n+1 else n
def turn (r : ℕ) (u : Bool) (a : ℤ) : ℤ := if u then r-1-a else a
def point (n : ℕ) (u : Bool) (a : ℤ) : Cycle n := (turn n u a : Cycle n)
def label (u : Bool) (k j d : ℕ) := Forcing.index u k ((j:ℤ)-128-d)

abbrev Inputs (n : ℕ) := ∀ k, Fin (width n k) → ℝ
def reverse (r : ℕ) (u : Bool) (d : ℕ) := if u then r-1-d else d
def localInput {n : ℕ} (v : Inputs n) (u : Bool) (k d : ℕ) :=
  srcSign u k * (if h : reverse (width n k) u d < width n k then v k ⟨_,h⟩ else 0)

variable {n k j d : ℕ}

lemma width_range (n k : ℕ) : n-1 ≤ width n k ∧ width n k ≤ n+1 := by
  unfold width;split_ifs <;> omega

lemma width_cast (h : 0 < n) (k : ℕ) : (width n k:ℤ) = (n:ℤ) - Forcing.shift k := by
  unfold width Forcing.shift;split_ifs <;> omega

lemma turn_twice (r : ℕ) (u : Bool) (a : ℤ) : turn r u (turn r u a) = a := by
  cases u <;> simp [turn]

lemma turn_cancel (h : 0 < n) (u : Bool) (k : ℕ) (a l : ℤ) :
    turn n u a - Forcing.index u k l = turn (width n k) u (a-l) := by
  cases u <;> simp only [turn,Forcing.index,width_cast h,if_true,Bool.false_eq_true,if_false] <;> ring

lemma index_twice (u : Bool) (k : ℕ) (l : ℤ) :
    Forcing.index u k (Forcing.index u k l) = l := by cases u <;> simp [Forcing.index]

lemma unique (u : Bool) (k j : ℕ) : Function.Injective (label u k j) := by
  intro d t h
  unfold label at h;cases u <;> simp only [Forcing.index,if_true,Bool.false_eq_true,if_false] at h <;> omega

lemma reverse_lt (h : d < n) (u : Bool) : reverse n u d < n := by unfold reverse;split <;> omega
lemma rev_cast (h : d < n) (u : Bool) : (reverse n u d:ℤ) = turn n u d := by
  unfold reverse turn;split <;> omega

lemma read_local (hn : 528 ≤ n) (v : Inputs n) (u : Bool) (k j d : ℕ) (hd : d < 256) :
    extend (v k) (point n u ((j:ℤ)-128)-(label u k j d:Cycle n)) =
      srcSign u k * localInput v u k d := by
  have w := width_range n k
  have p : d < width n k := by omega
  have a : point n u ((j:ℤ)-128)-(label u k j d:Cycle n) =
      (reverse (width n k) u d:Cycle n) := by
    rw [point,label,← Int.cast_sub,turn_cancel (by omega),sub_sub_cancel,←rev_cast p,
      Int.cast_natCast]
  rw [a,localInput,←mul_assoc,src_sq,one_mul,dif_pos (reverse_lt p u)]
  exact source_value _ (by omega) ⟨_,reverse_lt p u⟩

lemma read_pos (hn : 528 ≤ n) (v : Inputs n) (u : Bool) (k : ℕ)
    (hj : j < 256) (l : ℤ) (hl : |l| ≤ 126)
    (ne : extend (v k) (point n u ((j:ℤ)-128)-(l:Cycle n)) ≠ 0) :
    ∃ d < j, label u k j d = l := by
  obtain ⟨b,hb,w⟩ := support _ _ ne
  have m := width_range n k
  have t : turn n u ((j:ℤ)-128)-l = (b:ℤ) := by
    rw [abs_le] at hl
    apply no_wrap (n:=n)
    · unfold turn;rw [abs_lt]; split <;> omega
    · rw [Int.cast_sub,Int.cast_natCast];exact w
  let d := reverse (width n k) u b
  have a : ((j:ℤ)-128) - Forcing.index u k l = (d:ℤ) := by
    have e := turn_cancel (n:=n) (by omega) u k ((j:ℤ)-128) (Forcing.index u k l)
    rw [index_twice,t] at e
    rw [show (d:ℤ) = turn (width n k) u b from rev_cast hb u,e,turn_twice]
  have z := Forcing.shift_range k
  refine ⟨d,?_,?_⟩
  · rw [abs_le] at hl;unfold Forcing.index at a;split at a <;> omega
  rw [label,←a,sub_sub_cancel,index_twice]

end
end SphericalDesigns.Construction.Window
