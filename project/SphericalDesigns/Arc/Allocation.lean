import SphericalDesigns.Arc.Blend

/-! The exact polar sum, reindexed by level as seen from the selected
end. For the second group of orders a level can pass the equator. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Transition Low Bessel
noncomputable section
set_option maxHeartbeats 1200000

abbrev Label := ℕ × Bool × Bool
abbrev Plan := Label → Row
def labels (r : Fin 4) : Finset Label := range (endAt r) ×ˢ univ ×ˢ univ
def both (f : Bool → Bool → ℝ) : ℝ := ∑ e, ∑ i, f e i
def two (f : Bool → ℝ) := f false + f true

def site (n : ℕ) (south : Bool) (d : ℕ) := if south then n-1-d else d
def localRow (r : Fin 4) (n : ℕ) (S E : ℕ → ℝ) (south : Bool) (d : ℕ) :=
  let j := site n south d
  earmark r d (S j) (E j)

lemma both_eq (f : Bool → Bool → ℝ) : both f = two (fun e => two (f e)) := by
  simp only [both,Fintype.sum_bool,two]
  ring

lemma total (r : Fin 4) (f : Label → ℝ) :
    ∑ z ∈ labels r, f z = ∑ d ∈ range (endAt r), both (fun e i => f (d,e,i)) := by
  simp only [labels,sum_product,both]

lemma physical_rows {n : ℕ} (hn : 528 ≤ n) (r : Fin 4) (S E : ℕ → ℝ) (south : Bool) :
    charged r n S E south = ∑ d ∈ range (endAt r), localRow r n S E south d := by
  have cap : endAt r ≤ n := by have := (start_end r).2;omega
  have t : charged r n S E south = ∑ d ∈ range n,localRow r n S E south d := by
    cases south
    · rfl
    · simp only [charged,localRow,site,if_true]
      rw [←sum_range_reflect (fun j => earmark r (n-1-j) (S j) (E j)) n]
      apply sum_congr rfl
      intro j hj
      have h := mem_range.mp hj
      rw [show n-1-(n-1-j) = j by omega]
  rw [t]
  refine (sum_subset (range_mono cap) ?_).symm
  intro d _ nd
  exact outside (not_lt.mp (mt mem_range.mpr nd)) _ _

def part (R : Plan) (r : Fin 4) (m : ℕ) (a : ℕ → ℝ) (M : ℝ) (d : ℕ) (e i : Bool) :=
  (R (d,e,i)).value m (degree r) a - (R (d,e,i)).debit m*M

def allowance (R : Plan) (r : Fin 4) (m : ℕ) := ∑ z ∈ labels r, (R z).debit m

structure Valid (R : Plan) (r : Fin 4) (m : ℕ) : Prop where
  rules : ∀ d < endAt r, ∀ e i, (R (d,e,i)).Rules r
  cost : allowance R r m ≤ 1/10^8

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {south : Bool} {A : ℕ → ℝ}
    {R : Plan} {a c : ℕ → ℝ} {reward : (ℕ → ℝ) → ℝ}

def LocalLower (R : Plan) (L n : ℕ) (row : Fin 26) (a c : ℕ → ℝ)
    (m : ℕ) (v : Fin (k+1) → ℝ) (south : Bool) (A : ℕ → ℝ) : Prop :=
  let r := index (m+1)
  ∀ d < endAt r,
    both (part R r m (vector L n A) (Bessel.size L n A) d) ≤
    localRow r n (realRow L n row a c m v) (plain L n row a c m v) south d

theorem comparison (g : Counts.Grid L n row) (large : 1000 ≤ L) (top : m+1+k < L)
    (sp : Spectrum m L n v south A)
    (valid : Valid R (index (m+1)) m)
    (lower : LocalLower R L n row a c m v south A)
    (check : Adequate (active m (degree (index (m+1)))) (index (m+1))
      (aggregate (labels (index (m+1))) R (index (m+1)) m) reward) :
    Comparison L n row a c m v south A (reward (vector L n A)) := by
  let r := index (m+1)
  have b := check (vector L n A)
  rw [aggregate_eq] at b
  simp only [vector_sq] at b
  have u : (∑ z ∈ labels r, (R z).value m (degree r) (vector L n A)) -
      allowance R r m * Bessel.size L n A ≤ polar L n row a c m v south := by
    rw [allowance,sum_mul,←sum_sub_distrib,total,polar,physical_rows (size_n g large)]
    exact sum_le_sum fun d hd => lower d (mem_range.mp hd)
  have d := mul_le_mul_of_nonneg_right valid.cost (size_pos g A)
  have e := sp.target_le g top r
  unfold Comparison
  dsimp only [Bessel.cost]
  unfold r at *
  linarith only [b,u,d,e,size_pos g A]

end
end SphericalDesigns.Construction.Arc
