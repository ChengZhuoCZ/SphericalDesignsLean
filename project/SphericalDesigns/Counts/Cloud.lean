import SphericalDesigns.Counts.Spacing
import SphericalDesigns.SphericalChart

/-! The labelled cloud for every real input in a checked box. The
separation bound is stated for the ambient chord metric. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (polygonAngle)
noncomputable section
set_option maxHeartbeats 900000

abbrev Group (L n : ℕ) (i : Fin 26) (j : ℕ) := Fin (q L n i j) ⊕ Fin (p L n i j)
abbrev Vertex (L n : ℕ) (i : Fin 26) := Σ j : Fin n, Group L n i j.val

variable {L n j k : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

def first : Group L n i j → Bool := Sum.elim (fun _ => true) (fun _ => false)

def az : Group L n i j → ℝ :=
  Sum.elim (polygonAngle _ (phaseA n j)) (polygonAngle _ (phaseB n j))

def seed (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (w : Vertex L n i) : Sphere2 :=
  latlon (ordinate L n i X Y (first w.2) w.1.val / L) (az w.2)

theorem Grid.cardinality (g : Grid L n i) : Fintype.card (Vertex L n i) = L^2 := by
  rw [Fintype.card_sigma]
  simp only [Group,Fintype.card_sum,Fintype.card_fin,split_sum]
  rw [Fin.sum_univ_eq_sum_range]
  exact g.total

def Grid.number (g : Grid L n i) : Fin (L^2) ≃ Vertex L n i :=
  (Fintype.equivFinOfCardEq g.cardinality).symm

lemma Grid.branch_gap (g : Grid L n i) (B : InCells i n X Y) (j : Fin n)
    (x : Fin (q L n i j)) (y : Fin (p L n i j)) :
    1/(2*(L:ℝ)) < dist (seed L n i X Y ⟨j,.inl x⟩) (seed L n i X Y ⟨j,.inr y⟩) := by
  by_cases h : q L n i j = p L n i j
  · exact paired_gap g.positive x y (phaseA n j) h (g.angle_margin B j.isLt true)
      (g.angle_margin B j.isLt false)
  · exact scaled_gap g.positive (g.different_sizes B j.isLt (Nat.zero_lt_of_lt y.isLt) h)
      (g.angle B j.isLt true) (g.angle B j.isLt false)

lemma Grid.same (g : Grid L n i) (B : InCells i n X Y) (j : Fin n) (x y : Group L n i j.val)
    (ne : x ≠ y) :
    1/(2*(L:ℝ)) < dist (seed L n i X Y ⟨j,x⟩) (seed L n i X Y ⟨j,y⟩) := by
  rcases x with x|x <;> rcases y with y|y
  · exact single_gap g.positive x y (phaseA n j) (fun h => ne (congrArg Sum.inl h))
      (g.angle_margin B j.isLt true)
  · exact g.branch_gap B j x y
  · rw [dist_comm]
    exact g.branch_gap B j y x
  · have pq : p L n i j ≤ q L n i j := by
      by_cases e : levelN n j = 0
      · rw [((g.sizes j.isLt).1 e).2]; omega
      · exact ((g.sizes j.isLt).2 e).2.1
    exact single_gap g.positive x y (phaseB n j) (fun h => ne (congrArg Sum.inr h))
      ((Nat.cast_le.mpr pq).trans_lt (g.angle_margin B j.isLt false))

theorem Grid.separated (g : Grid L n i) (B : InCells i n X Y)
    (u v : Vertex L n i) (ne : u ≠ v) :
    1/(2*(L:ℝ)) < dist (seed L n i X Y u) (seed L n i X Y v) := by
  obtain ⟨j,x⟩ := u
  obtain ⟨k,y⟩ := v
  rcases lt_trichotomy j k with jk|jk|jk
  · exact scaled_gap g.positive (g.across B jk k.isLt (first x) (first y))
      (g.angle B j.isLt _) (g.angle B k.isLt _)
  · subst k
    exact g.same B j x y (fun h => ne (congrArg (Sigma.mk j) h))
  · rw [dist_comm]
    exact scaled_gap g.positive (g.across B jk j.isLt (first y) (first x))
      (g.angle B k.isLt _) (g.angle B j.isLt _)

theorem Grid.moved_injective (g : Grid L n i) (B : InCells i n X Y)
    (f : Vertex L n i → Sphere2) (move : ∀ u, dist (f u) (seed L n i X Y u) ≤ 85/1000/L) :
    Function.Injective f := by
  apply injective_of_separated_motion (seed L n i X Y) f (85/1000/L)
  · intro u v h
    apply lt_trans _ (g.separated B u v h)
    have p := g.positive
    field_simp
    norm_num
  · intro u
    rw [dist_comm]
    exact move u

theorem Grid.exponential_injective (g : Grid L n i) (B : InCells i n X Y)
    (w : Vertex L n i → Ambient)
    (perp : ∀ u, inner ℝ (seed L n i X Y u).val (w u) = 0)
    (budget : ∀ u, ‖w u‖ ≤ 85/1000/L) :
    Function.Injective (fun u => exponential (seed L n i X Y u) (w u) (perp u)) :=
  g.moved_injective B _ fun u => (exponential_distance _ _ _).trans (budget u)

end
end SphericalDesigns.Construction.Counts
