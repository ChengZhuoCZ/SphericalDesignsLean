import SphericalDesigns.Arc.Validated

/-! The cloud, and the precise remaining matrix checks in the first
inequality of (5). No hypothesis about L occurs in these checks. -/
namespace SphericalDesigns.Construction.Arc
open Low Bessel Finset
open SphericalDesigns.Polar (OscRows)
noncomputable section
set_option maxHeartbeats 1300000

def comparisonMatrix (r : Fin 4) (l u : ℕ) (ρ : Tuning) (m : ℕ) : Bessel.Matrix :=
  aggregate (labels r) (plan r (l+1) (u+1) ρ) r m

def Endpoint (r : Fin 4) (l u : ℕ) (ρ : Tuning) (S : Finset ℕ) (m : ℕ) :=
  Adequate S r (comparisonMatrix r l u ρ m) (fun _ => 0)

def Matrices : Prop :=
  ∀ m : ℕ, m+1 < 310 →
    let r := index (m+1)
    ∃ l u ρ, l ≤ m ∧ m ≤ u ∧ Endpoint r l u ρ (active m (degree r)) l ∧
      Endpoint r l u ρ (active m (degree r)) u

variable {L n m k l u : ℕ} {row : Fin 26} {X Y : ℕ → ℝ} {v : Fin (k+1) → ℝ}
  {A : ℕ → ℝ} {south : Bool} {ρ : Tuning} {reward : (ℕ → ℝ) → ℝ}

theorem order_lower (g : Counts.Grid L n row) (hi : row.val < 25) (big : 1000 ≤ L)
    (B : UniformCells row n X Y) (top : m+1+k < L) (small : m+1 < 310)
    (sp : Spectrum m L n v south A) (ml : l ≤ m) (mu : m ≤ u)
    (test : Adequate (active m (degree (index (m+1)))) (index (m+1))
      (comparisonMatrix (index (m+1)) l u ρ m) reward) :
    Comparison L n row (Counts.ordinate L n row X Y true)
      (Counts.ordinate L n row X Y false) m v south A (reward (vector L n A)) :=
  arc_comparison g big (B.inCells hi) top sp (valid_plan _ _ _ ρ _)
    (plan_covers g hi big B small (Nat.succ_le_succ ml) (Nat.succ_le_succ mu) ρ south) test

theorem uniform_frame (cert : Matrices) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (B : UniformCells row n X Y) (y : OscRows (L-1)) :
    17/10000*‖y‖^2 ≤ Counts.samples L n row X Y y := by
  refine all_orders g big (B.inCells hi) ?_ y
  intro m hm
  obtain ⟨l,u,t,ml,mu,a,b⟩ := cert m hm
  let r := index (m+1)
  exact ⟨_,valid_plan r (l+1) (u+1) t m,
    plan_covers g hi big B hm (Nat.succ_le_succ ml) (Nat.succ_le_succ mu) t,
    interpolate (labels r) _ r _ ml mu a b⟩

theorem uniform_cloud (cert : Matrices) (L : ℕ) (big : 1000 ≤ L) :
    ∃ (n : ℕ) (i : Fin 26), Counts.Grid L n i ∧ i.val < 25 ∧
      Fintype.card (Counts.Vertex L n i) = L^2 ∧
      (∃ X Y, UniformCells i n X Y) ∧
      ∀ X Y, UniformCells i n X Y →
        (∀ u v : Counts.Vertex L n i, u ≠ v → 1/(2*(L:ℝ)) <
          dist (Counts.seed L n i X Y u) (Counts.seed L n i X Y v)) ∧
        (∀ y : OscRows (L-1), 17/10000*‖y‖^2 ≤ Counts.samples L n i X Y y) := by
  obtain ⟨n,i,g,_,h⟩ := Counts.has_grid L (by omega)
  have hi := (h big).1
  exact ⟨n,i,g,hi,g.cardinality,uniform_nonempty hi n,fun _ _ B =>
    ⟨g.separated (B.inCells hi),uniform_frame cert g hi big B⟩⟩

end
end SphericalDesigns.Construction.Arc

