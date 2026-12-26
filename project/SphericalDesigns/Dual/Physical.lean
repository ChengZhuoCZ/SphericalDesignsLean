import SphericalDesigns.Dual.Estimate
import SphericalDesigns.Dual.Margin
import SphericalDesigns.Triangle.Cover

/-! Application to the actual signed difference of the two rings
at the physical order q. The coefficient vector v here includes
the factor 1/L from the gradient, removed in potential. -/
namespace SphericalDesigns.Construction.Dual
open Real Finset Low Bessel Arc SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 28000

variable {L n k : ℕ} {row : Fin 26} {d : Fin 6} {D : Triangle.Columns}
  {v : Fin (k+1) → ℝ} {s : Bool} {A X Y : ℕ → ℝ}

def potential (d : Fin 6) (L : ℕ) (v : Fin (k+1) → ℝ) (a : ℝ) :=
  ((slot d+1:ℕ):ℝ)*L*channel (slot d+1) k v (a/L)

def ring (L n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (d : Fin 6) (v : Fin (k+1) → ℝ)
    (s : Bool) :=
  let j := site n s d
  2 * pair d (potential d L v (Counts.ordinate L n row X Y true j))
    (potential d L v (Counts.ordinate L n row X Y false j))

lemma physical (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A) (a : ℝ) :
    potential d L v a =
      β L n/B * product (full L n (slot d) A) 0 (relative L n s a) := by
  have p := (beta g).1
  have u := B_pos
  rw [product,Nat.cast_zero,zero_mul,add_zero,h.full_eq,mul_assoc B,xG g,
    Bessel.angle,relative_turn g,potential]
  field_simp

lemma ring_eq (g : Counts.Grid L n row) (h : Spectrum (slot d) L n v s A) (X Y : ℕ → ℝ) :
    ring L n row X Y d v s =
      β L n/B * (2 * probe d (full L n (slot d) A)
        (relative L n s (Counts.ordinate L n row X Y true (site n s d)))
        (relative L n s (Counts.ordinate L n row X Y false (site n s d)))) := by
  simp only [ring,physical g h,probe,pair]
  split <;> ring

lemma Solution.ring_bound (z : Solution D d) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (h : Spectrum (slot d) L n v s A) :
    |ring L n row X Y d v s| ≤ quota D d L n A := by
  have w := z.estimate g h (station_box g hi big (show d.val < 304 by omega) s u)
  have bp : 0 < β L n/B := div_pos (beta g).1 B_pos
  have bl : β L n/B ≤ 1 := (div_le_one B_pos).mpr (beta g).2.1
  rw [ring_eq g h,abs_mul,abs_of_pos bp]
  refine (mul_le_of_le_one_left (abs_nonneg _) bl).trans ?_
  rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
  exact w

lemma energy_control (g : Counts.Grid L n row) (top : slot d+1+k < L)
    (h : Spectrum (slot d) L n v s A) :
    size L n A ≤ 4*((L:ℝ)^2 * (2*∑ j, (v j)^2)) := by
  have q := energy_split g.large top v
  dsimp only at q
  rw [(small_slot d).2.2] at q
  obtain ⟨a,b,l⟩ := splitY (L:=L) (energy_pos (slot d) L v) (energy_cont top v)
    (by have := g.large;omega) 1
  have p : (Transition.poleCost 1:ℝ) ≤ 1 :=
    by exact_mod_cast (show Transition.poleCost 1 ≤ 1 by decide +kernel)
  have c : (Transition.centralCost 1:ℝ) ≤ 1 :=
    by exact_mod_cast (show Transition.centralCost 1 ≤ 1 by decide +kernel)
  have w := h.size_bound g top
  norm_num [Transition.inflation] at w
  rw [←full_energy (by have := g.large;omega : 0 < L) (slot d) v]
  linarith only [w,q,a,b,l,mul_le_mul_of_nonneg_right p a,mul_le_mul_of_nonneg_right c b]

def Qualified (D : Triangle.Columns) (d : Fin 6) :=
  ∃ ρ : Tuning, Adequate (indices d) 1 (comparisonMatrix 1 (slot d) (slot d) ρ (slot d)) (saved D d)

lemma qualify {S : Gram.Spec} (h : Triangle.Region S) (lo : S.a-1 = slot d)
    (up : S.h-1 = slot d) (r : S.r = 1) (q : Triangle.Verified S D (slot d) (slot d)) :
    Qualified D d := by
  have z := q.reserve_bound r
  rw [Triangle.form_ident h,r,lo,up] at z
  exact ⟨S.tuning,z⟩

lemma Qualified.comparison (z : Qualified D d) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (top : slot d+1+k < L)
    (h : Spectrum (slot d) L n v s A) :
    Comparison L n row (Counts.ordinate L n row X Y true) (Counts.ordinate L n row X Y false)
      (slot d) v s A (saved D d (vector L n A)) := by
  obtain ⟨ρ,vf⟩ := z
  apply order_lower (ρ:=ρ) (reward:=saved D d) g hi big u top
    (by have := small_slot d;omega) h le_rfl le_rfl
  rw [(small_slot d).2.2]
  exact vf

end
end SphericalDesigns.Construction.Dual

