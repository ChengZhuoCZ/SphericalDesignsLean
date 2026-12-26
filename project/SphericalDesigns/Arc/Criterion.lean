import SphericalDesigns.Arc.Tariff

/-! Reduction of all the low frequencies to finite matrices, scalar
budgets and geometric enclosures. The comparison below uses actual
signed samples on the sphere and the actual meridian frequencies. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Low Bessel SphericalDesigns.Mask.Tail
open SphericalDesigns.Polar (OscRows)
noncomputable section
set_option maxHeartbeats 1300000

def Covers (R : Plan) (L n : ℕ) (row : Fin 26) (a c : ℕ → ℝ) (m : ℕ) (south : Bool) : Prop :=
  let r := index (m+1)
  ∀ d < endAt r, ∀ e i : Bool,
    let j := site n south d
    let W := tariff r d m (Counts.q L n row j) (Counts.p L n row j) e i
    (W = 0 ∧ (R (d,e,i)).W = 0) ∨
    Permits (R (d,e,i)) L n d e i (relative L n south (a j)) (relative L n south (c j)) W

def MatrixTest (R : Plan) (m : ℕ) (reward : (ℕ → ℝ) → ℝ) :=
  let r := index (m+1)
  Adequate (active m (degree r)) r (aggregate (labels r) R r m) reward

lemma Row.empty {R : Row} (h : R.W = 0) (m N : ℕ) (a : ℕ → ℝ) :
    R.value m N a = 0 ∧ R.debit m = 0 := by
  simp [value,lower,weight,price,penalty,debit,h]

variable {m k L n : ℕ} {row : Fin 26} {v : Fin (k+1) → ℝ} {south : Bool} {A : ℕ → ℝ}
    {R : Plan} {a c X Y : ℕ → ℝ} {reward : (ℕ → ℝ) → ℝ}

lemma max_end (r : Fin 4) : endAt r ≤ 304 := by unfold endAt;split <;> decide

theorem at_site (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (sites : SiteBounds L n a c) (match0 : endsMatch n a c)
    (sp : Spectrum m L n v south A) (valid : Valid R (index (m+1)) m)
    (u : Covers R L n row a c m south) : LocalLower R L n row a c m v south A := by
  intro d hd
  let r := index (m+1)
  let j := site n south d
  have hn := size_n g big
  have h : d < 304 := hd.trans_le (max_end _)
  have dn : d < n := by omega
  obtain ⟨p,q⟩ := sites.gaps j (site_lt dn south)
  have p1 := near_of g dn (south:=south) p
  have q1 := near_of g dn (south:=south) q
  refine le_trans ?_ (bill_le g big match0 hd m v south)
  unfold bill both
  apply sum_le_sum
  intro e _
  apply sum_le_sum
  intro i _
  rcases u d hd e i with ⟨l,w⟩|cert
  · obtain ⟨v0,d0⟩ := Row.empty w m (degree r) (vector L n A)
    unfold part
    rw [v0]
    simp [d0,l]
  · exact physical g big h sp (valid.rules d hd e i) p1 q1 cert

theorem arc_comparison (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (B : Counts.InCells row n X Y) (top : m+1+k < L)
    (sp : Spectrum m L n v south A) (valid : Valid R (index (m+1)) m)
    (u : Covers R L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) m south) (test : MatrixTest R m reward) :
    Comparison L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) m v south A (reward (vector L n A)) :=
  comparison g big top sp valid (at_site g big (g.sites B) (endsMatch_true L n row X Y) sp valid u) test

theorem polar_tests (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (B : Counts.InCells row n X Y)
    (cert : ∀ m, m+1 < 310 → ∃ R, Valid R (index (m+1)) m ∧
      (∀ s, Covers R L n row (Counts.ordinate L n row X Y true)
        (Counts.ordinate L n row X Y false) m s) ∧ MatrixTest R m (fun _ => 0)) :
    PolarTests L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) (L-1) := by
  refine to_tests g (by omega : L-1 < L) ?_
  intro j hj v s A sp
  obtain ⟨R,r,a,t⟩ := cert j.val hj
  have top : j.val+1+Orders.width j < L := by unfold Orders.width;omega
  exact arc_comparison g big B top sp r (a s) t

theorem all_orders (g : Counts.Grid L n row) (big : 1000 ≤ L)
    (B : Counts.InCells row n X Y)
    (cert : ∀ m, m+1 < 310 → ∃ R, Valid R (index (m+1)) m ∧
      (∀ s, Covers R L n row (Counts.ordinate L n row X Y true)
        (Counts.ordinate L n row X Y false) m s) ∧ MatrixTest R m (fun _ => 0))
    (y : OscRows (L-1)) : 17/10000*‖y‖^2 ≤ Counts.samples L n row X Y y :=
  frame g big B (polar_tests g big B cert) y

end
end SphericalDesigns.Construction.Arc
