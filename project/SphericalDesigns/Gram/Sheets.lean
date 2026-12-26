import SphericalDesigns.Gram.Support
import SphericalDesigns.Moments.Components

/-! Linearity of full signed Gram products as a function of their
weights, with unweighted integer columns shared by all order groups. -/
namespace SphericalDesigns.Construction.Gram
open SphericalDesigns.VerifiedDot Moments Finset Low
set_option maxHeartbeats 1500000
set_option maxRecDepth 24000

abbrev Sheet := Bool → ℕ → ℤ
def cell (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (i k : ℕ) :=
  ∑ p ∈ range 17, W d e p*stored (V d e p) i*stored (V d e p) k

def element (W : Weights) (V : Bank) (e : Bool) (i k : ℕ) :=
  ∑ d ∈ range 304, cell W V d e i k

def packed (W : Weights) (V : Bank) (e : Bool) (i : ℕ) :=
  zword 768 (width i+1) (fun j => element W V e i (col i j))

def Exact (V : Bank) (W : Weights) (A : Sheet) :=
  ∀ e i, i ≤ 2160 → A e i = packed W V e i

def truncated (D : ℕ) (W : Weights) : Weights := fun d e p => if d < D then W d e p else 0

variable {V : Bank} {F : Data} {W W' : Weights} {A A' : Sheet} {S : Spec}
  {i j k : ℕ}

lemma cell_zero (q : ∀ p < 17, W j e p = 0) (V : Bank) (i k : ℕ) : cell W V j e i k = 0 := by
  exact sum_eq_zero fun p h => by rw [q p (mem_range.mp h),zero_mul,zero_mul]

lemma level_cell (W : Weights) (V : Bank) (d : ℕ) (e : Bool) (i n : ℕ) :
    level W V d e i n = zword 768 n (fun j => cell W V d e i (col i j)) := by
  simp only [level_eq,accum_eq,cell]

lemma element_add (W W' : Weights) (V : Bank) (e : Bool) (i k : ℕ) :
    element (W+W') V e i k = element W V e i k+element W' V e i k := by
  simp only [element,cell,Pi.add_apply,add_mul,sum_add_distrib]

lemma element_congr (h : ∀ d < 304, ∀ e, ∀ p < 17, W d e p = W' d e p)
    (V : Bank) (e : Bool) (i k : ℕ) : element W V e i k = element W' V e i k := by
  apply sum_congr rfl
  intro d u
  apply sum_congr rfl
  intro p v
  rw [h d (mem_range.mp u) e p (mem_range.mp v)]

lemma zero_exact (V : Bank) : Exact V 0 0 := by
  intro e i hi
  simp [packed,zword,element,cell]

theorem Exact.add (h : Exact V W A) (g : Exact V W' A') : Exact V (W+W') (A+A') := by
  intro e i hi
  simp only [Pi.add_apply,h e i hi,g e i hi,packed,element_add,zadd]

theorem Exact.rename (h : Exact V W A)
    (same : ∀ d < 304, ∀ e, ∀ p < 17, W d e p = W' d e p) :
    Exact V W' A := by
  intro e i hi
  rw [h e i hi]
  simp only [packed,element_congr same]

lemma Checked.element (v : Checked V F) (w : WeightsFit W S)
    (e : Bool) (hi : i ≤ 2160) (hk : k ≤ 2160) :
    Gram.element (truncated (endAt S.r) W) V e i k = S.zdir F e i k := by
  rw [Gram.element,Spec.zdir,accum_eq]
  have le := Arc.max_end S.r
  rw [←sum_subset (range_mono le)]
  · apply sum_congr rfl
    intro d hd
    have h := mem_range.mp hd
    rw [cell,Spec.zgroup,accum_eq]
    apply sum_congr rfl
    intro p hp
    have l := mem_range.mp hp
    rw [truncated,if_pos h,w d h e p l,v.value (h.trans_le le) e l hi,
      v.value (h.trans_le le) e l hk,Spec.zpiece]
  · intro d _ hd
    apply cell_zero
    intro p _
    rw [truncated,if_neg (mt mem_range.mpr hd)]

theorem Exact.zdir (h : Exact V (truncated (endAt S.r) W) A) (v : Checked V F)
    (w : WeightsFit W S) (e : Bool) (hi : i ≤ 2160) :
    A e i = zword 768 (width i+1) (fun j => S.zdir F e i (col i j)) := by
  rw [h e i hi]
  exact zcongr fun j l => v.element w e hi ((inside_row hi).mp l)

end SphericalDesigns.Construction.Gram
