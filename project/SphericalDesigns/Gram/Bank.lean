import SphericalDesigns.Gram.Packed
import SphericalDesigns.Gram.Error

/-! A verified bank of columns can be used for many different sets
of order multipliers. This statement includes the signs of all terms. -/
namespace SphericalDesigns.Construction.Gram
open SphericalDesigns.VerifiedDot Moments Low
set_option maxHeartbeats 1800000
set_option maxRecDepth 24000

abbrev Bank := ℕ → Bool → ℕ → ℕ
abbrev Weights := ℕ → Bool → ℕ → ℤ
def Checked (V : Bank) (F : Data) :=
  ∀ d < 304, ∀ e, ∀ p < 17, sampleTest d (F d) e p (V d e p)
def WeightsFit (W : Weights) (S : Spec) :=
  ∀ d < endAt S.r, ∀ e, ∀ p < 17, W d e p = S.w d e p

def contribution (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (i n p : ℕ) :=
  let X := V d e p
  let w := W d e p
  if w = 0 then (0:ℤ) else
  let b := stored X i
  if b = 0 then (0:ℤ) else (w*b)*segment n i X

def level (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (i n : ℕ) :=
  accum (contribution W V d e i n) 17

def side (W : Weights) (V : Bank) (D : ℕ) (e : Bool) (i n : ℕ) :=
  accum (fun d => level W V d e i n) D

variable {W : Weights} {V : Bank} {S : Spec} {F : Data} {d i n k p : ℕ}

lemma Checked.value (h : Checked V F) (hd : d < 304) (e : Bool) (hp : p < 17) (hi : i ≤ 2160) :
    stored (V d e p) i = sample d (F d) e p i := sampleTest_spec hd hp (h d hd e p hp) hi

lemma contribution_eq (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (i n p : ℕ) :
    contribution W V d e i n p =
      zword 768 n (fun j => (W d e p*stored (V d e p) i)*stored (V d e p) (col i j)) := by
  unfold contribution
  dsimp only
  split
  · next h => simp [h,zword]
  split
  · next h => simp [h,zword]
  rw [segment_eq,zsmul]

lemma level_eq (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (i n : ℕ) :
    level W V d e i n = zword 768 n (fun j => accum
      (fun p => (W d e p*stored (V d e p) i)*stored (V d e p) (col i j)) 17) := by
  rw [level,←accum_word]
  exact congrArg (fun f => accum f 17) (funext (contribution_eq W V d e i n))

lemma Checked.level (h : Checked V F) (w : WeightsFit W S) (hd : d < endAt S.r)
    (e : Bool) (hn : ∀ j < n, col i j ≤ 2160) :
    Gram.level W V d e i n = zword 768 n (fun j => S.zgroup F d e i (col i j)) := by
  rw [level_eq]
  apply zcongr
  intro j hj
  have k := hn j hj
  have u : i ≤ 2160 := by unfold col at k;omega
  have l := hd.trans_le (Arc.max_end S.r)
  rw [Spec.zgroup,accum_eq,accum_eq]
  apply Finset.sum_congr rfl
  intro p hp
  have t := Finset.mem_range.mp hp
  rw [w d hd e p t,h.value l e t u,h.value l e t k,Spec.zpiece]

lemma Checked.side (h : Checked V F) (w : WeightsFit W S) (e : Bool)
    (hn : ∀ j < n, col i j ≤ 2160) :
    Gram.side W V (endAt S.r) e i n = zword 768 n (fun j => S.zdir F e i (col i j)) := by
  unfold Gram.side Spec.zdir
  rw [←accum_word,accum_eq,accum_eq]
  apply Finset.sum_congr rfl
  intro d hd
  exact h.level w (Finset.mem_range.mp hd) e hn

end SphericalDesigns.Construction.Gram
