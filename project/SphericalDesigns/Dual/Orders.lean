import SphericalDesigns.Dual.Meridian
import SphericalDesigns.Dual.Chosen

/-! The order-by-order reserves belong to the same sample form.
The six indices are distinct. At one index we charge the real and
imaginary components to their own signed scores. -/
namespace SphericalDesigns.Construction.Dual
open Real Finset Low Arc Orders Staggered
open SphericalDesigns.Polar (OscRows)
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 28000

variable {L n : ℕ} {row : Fin 26} {X Y : ℕ → ℝ}

def pick {L : ℕ} (big : 1000 ≤ L) (d : Fin 6) : Fin (L-1) :=
  ⟨slot d,by have := small_slot d;omega⟩

lemma pick_injective (big : 1000 ≤ L) : Function.Injective (pick big) := by
  have h : ∀ i j, slot i = slot j → i = j := by decide +kernel
  exact fun i j e => h i j (congrArg Fin.val e)

def remainder (L n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (y : OscRows (L-1)) (m : Fin (L-1)) :=
  Orders.deficit L n (Counts.q L n row) (Counts.p L n row)
    (Counts.ordinate L n row X Y true) (Counts.ordinate L n row X Y false) y m

def total (L n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (y : OscRows (L-1)) :=
  Counts.samples L n row X Y y - 17/10000*‖y‖^2

lemma remainder_nonneg (cert : Matrices) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (y : OscRows (L-1)) (m : Fin (L-1)) :
    0 ≤ remainder L n row X Y y m := by
  have B := u.inCells hi
  refine sub_nonneg.mpr (each_order g big (g.frame B) (by omega) (close g big B) ?_ y m)
  apply polar_tests g big B
  intro l hl
  obtain ⟨a,b,t,h,p,q,r⟩ := cert l hl
  exact ⟨_,valid_plan _ (a+1) (b+1) t l,
    plan_covers g hi big u hl (Nat.succ_le_succ h) (Nat.succ_le_succ p) t,
    interpolate (labels _) _ _ _ h p q r⟩

lemma total_bound (cert : Matrices) (g : Counts.Grid L n row) (hi : row.val < 25)
    (big : 1000 ≤ L) (u : UniformCells row n X Y) (y : OscRows (L-1)) :
    ∑ d, remainder L n row X Y y (pick big d) ≤ total L n row X Y y := by
  have h := scores_lower (by omega : 0 < L) y (Counts.ordinate L n row X Y true)
    (Counts.ordinate L n row X Y false) (fun _ _ => abs_one)
    (fun _ h => g.phases h)
  have p : ∑ m, remainder L n row X Y y m ≤ total L n row X Y y := by
    simp only [remainder,Orders.deficit,sum_sub_distrib,←mul_sum,parts,total]
    exact sub_le_sub h le_rfl
  rw [←sum_image (pick_injective big).injOn]
  exact (sum_le_sum_of_subset_of_nonneg (subset_univ _)
    (fun m _ _ => remainder_nonneg cert g hi big u y m)).trans p

def north (n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (big : 1000 ≤ L) (y : OscRows (L-1))
    (d : Fin 6) := ring L n row X Y d (realPart L (coeff y (pick big d))) false

def south (n : ℕ) (row : Fin 26) (X Y : ℕ → ℝ) (big : 1000 ≤ L) (y : OscRows (L-1))
    (d : Fin 6) := ring L n row X Y d (imagPart L (coeff y (pick big d))) true

lemma one_order {d : Fin 6} (q : Qualified (witness d) d)
    (g : Counts.Grid L n row) (hi : row.val < 25) (big : 1000 ≤ L)
    (u : UniformCells row n X Y) (y : OscRows (L-1)) :
    |north n row X Y big y d| + |south n row X Y big y d| ≤
      (Transition.dualLimits d:ℝ)*(√2 * √(remainder L n row X Y y (pick big d))) +
      16/10^15 * ‖y‖ := by
  let m := pick big d
  let w := coeff y m
  have p : slot d+1+width m < L := by
    change m.val+1+width m < L
    unfold width;omega
  have a := two_components q (chosen d) g hi big u p (realPart L w) (imagPart L w)
  have z : mass L (realPart L w) + mass L (imagPart L w) = part y m :=
    scaled_sum (by omega : 0 < L) _ _
  have i : surplus L n row X Y d (realPart L w) + surplus L n row X Y d (imagPart L w) =
      remainder L n row X Y y m := by
    rw [remainder,Orders.deficit,scores_eq g (g.sites (u.inCells hi))]
    rw [surplus,surplus,sub_add_sub_comm,←mul_add,z]
    rfl
  dsimp only at a
  rw [i,z] at a
  have l : part y m ≤ ‖y‖^2 := by
    rw [← parts]
    exact single_le_sum (fun j _ => part_nonneg y j) (mem_univ _)
  exact a.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    ((sqrt_le_sqrt l).trans_eq (sqrt_sq (norm_nonneg y))) (by norm_num)))

end
end SphericalDesigns.Construction.Dual

