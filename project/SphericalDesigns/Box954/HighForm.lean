import SphericalDesigns.Box954.HighSites
import SphericalDesigns.Box954.PhysicalResidues

/-! Comparison with the actual adjoint. The east component has its
mean included. The meridian mean is subtracted on each polygon. -/
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
open Real Finset SphericalDesigns.Polar SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Staggered Orders
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536

lemma pair_swap (d q m : ℕ) (b : Bool) (x y : ℂ) :
    pairScore d q m b y x = pairScore d q m b x y := by
  rw [pairScore,pairScore,add_comm y x,← neg_sub x y,neg_div,norm_neg]

lemma signed_swap {d : ℕ} (lev : 45 ≤ d) (q p m : ℕ) (x y z w : ℂ) :
    signedRow d q p m z w x y = signedRow d q p m x y z w := by
  simp only [signedRow,if_neg (by omega : ¬(d=0 ∨ d=40))]
  rw [pair_swap d q m true x z,pair_swap d q m false y w]

def score (q : chartCell) (y : OscRows 953) (m : Fin 953) : ℝ :=
  scores 954 504 (lift firstSize) (lift secondSize)
    (lift (oriented q true)) (lift (oriented q false)) y m

lemma exchanged (q : chartCell) (y : OscRows 953) (m : Fin 953) :
    score q y m =
      scores 954 504 (lift firstSize) (lift secondSize)
        (lift (scaled q true)) (lift (scaled q false)) y m := by
  unfold score scores
  rw [← Fin.sum_univ_eq_sum_range,← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro j _
  simp only [priced,lift_at,oriented]
  by_cases e : reverse j
  · simp only [if_pos e,Bool.not_true,Bool.not_false]
    exact signed_swap e.2 ..
  · simp only [if_neg e]

lemma sign (j : Fin 504) : |localSourceSign j| = 1 := by
  unfold localSourceSign
  split <;> simp

lemma rings (q : chartCell) (y : OscRows 953) (j : Fin 504) (b : Bool) (N : ℕ) (s : ℝ) :
    ringMass N (fullCoeff q y j b true) (fullCoeff q y j b false) s =
      Orders.realRing 954 y (scaled q b j / ((954:ℕ):ℝ)) (localSourceSign j) s N := by
  have col (dir : Bool) : fullCoeff q y j b dir =
      realColumn 954 y (scaled q b j / ((954:ℕ):ℝ)) (localSourceSign j) dir := by
    funext a
    simp only [fullCoeff,angle,realColumn,ord,Nat.cast_ofNat]
    rfl
  rw [← mass_formula,col,col]
  rfl

theorem exact_form (q : chartCell) (y : OscRows 953) :
    actualFrame q y = form 954 504 (lift firstSize) (lift secondSize)
      (lift (scaled q true)) (lift (scaled q false)) (lift localSourceSign)
      (lift phaseA) (lift phaseB) y := by
  rw [physical_residue_exact,form,← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro j _
  simp only [lift_at,rings]

theorem lower (q : chartCell) (y : OscRows 953) : ∑ m, score q y m ≤ actualFrame q y := by
  simp only [exchanged,exact_form]
  apply scores_lower (by decide) y _ _ _ phases
  intro j hi
  let i : Fin 504 := ⟨j,hi⟩
  change |lift localSourceSign i| = 1
  rw [lift_at]
  exact sign i

theorem high (q : chartCell) (y : OscRows 953) (m : Fin 953) (large : 310 ≤ order m) :
    191/10^5 * part y m ≤ score q y m :=
  (grid q).high (by decide) y m large

theorem high_only (q : chartCell) (y : OscRows 953) (h : HighOnly y) :
    191/10^5 * ‖y‖^2 ≤ actualFrame q y := by
  refine le_trans ?_ (lower q y)
  rw [← parts,mul_sum]
  apply sum_le_sum
  intro m _
  rcases lt_or_ge (order m) 310 with lo|hi
  · rw [score,scores_zero 954 504 _ _ _ _ y m (h m lo),part_formula]
    simp [h m lo]
  · exact high q y m hi

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
