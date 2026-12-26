import SphericalDesigns.Gram.Sheets

/-! A patch holds the change in the weights on a subset of levels.
Unused levels have key zero. A nonzero key indexes a short table of
signed coefficients. Integrals are handled separately. -/
namespace SphericalDesigns.Construction.Gram
open SphericalDesigns.VerifiedDot Moments Finset
set_option maxHeartbeats 1800000
set_option maxRecDepth 24000

structure Patch where
  top : ℕ
  dict : ℕ
  amounts : Array (Array ℤ)

namespace Patch
def key (P : Patch) (d : ℕ) := (P.dict >>> (8*d))%256

def w (P : Patch) : Weights := fun d e p =>
  let k := P.key d
  if k = 0 then 0 else (((P.amounts[k-1]?).getD #[])[(if e then 17 else 0)+p]?).getD 0

def act (P : Patch) (V : Bank) (e : Bool) (i n d : ℕ) : ℤ :=
  if P.key d = 0 then 0 else level P.w V d e i n

def overlap (P : Patch) (i : ℕ) := (P.top+1-i)/2
def compute (P : Patch) (V : Bank) (e : Bool) (i : ℕ) :=
  accum (P.act V e i (P.overlap i)) 304

def limits (P : Patch) (C : ℕ → ℕ) : Prop :=
  P.top ≤ 2161 ∧ ∀ d : Fin 304, P.key d.val = 0 ∨ C d.val ≤ P.top

instance (P : Patch) (C : ℕ → ℕ) : Decidable (P.limits C) := by
  unfold limits;infer_instance

variable {P : Patch} {C : ℕ → ℕ} {V : Bank} {i k : ℕ}

lemma act_eq (P : Patch) (V : Bank) (e : Bool) (i n d : ℕ) :
    P.act V e i n d = zword 768 n (fun j => cell P.w V d e i (col i j)) := by
  rw [act]
  split
  · next h => simp [zword,cell,w,h]
  · exact level_cell ..

lemma compute_eq (P : Patch) (V : Bank) (e : Bool) (i : ℕ) :
    P.compute V e i = zword 768 (P.overlap i) (fun j => element P.w V e i (col i j)) := by
  unfold compute
  rw [show P.act V e i (P.overlap i) = fun d => zword 768 (P.overlap i)
    (fun j => cell P.w V d e i (col i j)) from funext (P.act_eq V e i _),accum_word]
  simp only [element,accum_eq]

lemma outside (q : P.limits C) (b : Supports V C) (e : Bool)
    (a : P.top ≤ k) (h : k ≤ 2160) : element P.w V e i k = 0 := by
  apply sum_eq_zero
  intro d hd
  have v := mem_range.mp hd
  rcases q.2 ⟨d,v⟩ with u|u
  · apply cell_zero
    intro p _
    simp [w,u]
  · apply sum_eq_zero
    intro p hp
    rw [b d v e p (mem_range.mp hp) k h (u.trans a),mul_zero]

lemma packed_eq (q : P.limits C) (b : Supports V C) (e : Bool) (h : i ≤ 2160) :
    P.compute V e i = packed P.w V e i := by
  have a : P.overlap i ≤ width i + 1 := by
    have := q.1
    unfold overlap width;omega
  rw [compute_eq,packed,zword,zword]
  apply sum_subset (range_mono a)
  intro j hj hj'
  have k := (inside_row h).mp (mem_range.mp hj)
  have t := mt mem_range.mpr hj'
  rw [outside q b e (by unfold col;unfold overlap at t;omega) k,zero_mul]

def ready (P : Patch) (V : Bank) (A : Sheet) (l n : ℕ) :=
  ∀ j : Fin n, ∀ e : Bool, A e (l+j.val) = P.compute V e (l+j.val)

instance (P : Patch) (V : Bank) (A : Sheet) (l n : ℕ) : Decidable (P.ready V A l n) := by
  unfold ready;infer_instance

def trim (P : Patch) (A : Sheet) : Sheet := fun e i => if i < P.top then A e i else 0

variable {n l m : ℕ} {A : Sheet}
lemma append (x : P.ready V A l n) (y : P.ready V A (l+n) m) : P.ready V A l (n+m) := by
  intro j e
  by_cases h : j.val < n
  · exact x ⟨j,h⟩ e
  · have u := y ⟨j.val-n,by omega⟩ e
    dsimp only at u
    rwa [show l+n+(j.val-n)=l+j.val by omega] at u

theorem exact (q : P.limits C) (b : Supports V C) (a : P.ready V A 0 P.top) :
    Exact V P.w (P.trim A) := by
  intro e i hi
  rw [trim]
  split
  · next h =>
    have t := a ⟨i,h⟩ e
    rw [zero_add] at t
    exact t.trans (packed_eq q b e hi)
  · next h =>
    rw [←packed_eq q b e hi,compute_eq,show P.overlap i = 0 by unfold overlap;omega]
    simp [zword]

end Patch
end SphericalDesigns.Construction.Gram
