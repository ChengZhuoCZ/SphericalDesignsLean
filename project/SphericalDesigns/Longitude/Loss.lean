import SphericalDesigns.Longitude.Group

namespace SphericalDesigns.Construction.Staggered
noncomputable section
set_option maxHeartbeats 650000

lemma nearest_loss (q r m : ℕ) :
    -100 * (paperPenalty m q : ℝ) ≤ nearestWeight q r m := by
  have p := penalty_pos m q
  unfold nearestWeight
  split_ifs <;> linarith

lemma single_loss {q : ℕ} (qp : 0 < q) (d m : ℕ) :
    -100 * (paperPenalty m q : ℝ) ≤ singleWeight d q m := by
  have p := penalty_pos m q
  simp only [singleWeight]
  split
  · linarith
  split
  · exact nearest_loss ..
  cases h : separateRate q (radius q m) with
  | none => change _ ≤ (0:ℝ); linarith
  | some R =>
    have hv := (separateRate_valid qp h).1
    simp only
    split_ifs
    · linarith [hv.1.bp]
    · linarith [hv.2.2.1]
    · exact mul_le_mul_of_nonneg_right (by linarith [hv.2.2.2]) (by positivity)

lemma pair_loss (d q m : ℕ) (north diff : Bool) :
    -100 * (paperPenalty m q : ℝ) ≤ pairWeight d q m north diff := by
  have p := penalty_pos m q
  have hv := pairRate_valid d (radius q m) north
  simp only [pairWeight]
  split
  · linarith
  split
  · exact nearest_loss ..
  split_ifs
  · linarith [hv.2.2.1]
  · linarith [hv.1.bp]
  · exact mul_le_mul_of_nonneg_right (by linarith [hv.2.2.2]) (by positivity)

/-- The narrow cap only needs an absolute bound of 4. The expensive
negative tail cannot occur there, since 0 < m < q. -/
lemma pair_loss_small {q m : ℕ} (mp : 0 < m) (small : m < q) (d : ℕ) (north diff : Bool) :
    -4 ≤ pairWeight d q m north diff := by
  let r := radius q m
  have eq : r = min m (q-m) := radius_small (by omega) small
  have hr : 0 < r := by omega
  have alt : m = r ∨ m = q-r := by omega
  have hv := pairRate_valid d r north
  simp only [pairWeight, ← (show r = radius q m from rfl), if_neg hr.ne', if_pos alt]
  by_cases h : nearRule d q r
  · rw [if_pos h, nearestWeight]
    split
    · norm_num
    · rw [if_pos (by omega)]
      norm_num
  · rw [if_neg h]
    split
    · linarith [hv.2.2.1]
    · linarith [hv.1.bp]

lemma solo_loss {q m : ℕ} (high : 310 ≤ m) (low : q = 0 ∨ 13 ≤ q)
    (d : ℕ) (x h : ℂ) {M : ℝ} (maj : siteNorm x h ≤ M) :
    -(2*(q:ℝ)) * (100 * ((m:ℝ)/13)^2 * M) ≤ solo d q m x h := by
  rcases low with z | qp
  · simp [z, solo]
  have p := penalty_cap high qp
  have aw := single_loss (by omega : 0 < q) d m
  have n : 0 ≤ siteNorm x h := by unfold siteNorm; positivity
  have u : -100 * ((m:ℝ)/13)^2 ≤ singleWeight d q m := by linarith only [aw,p]
  rw [solo, neg_mul, ← mul_neg, ← neg_mul, ← neg_mul]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have un : -100 * ((m:ℝ)/13)^2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _)
  exact (mul_le_mul_of_nonpos_left maj un).trans
    (mul_le_mul_of_nonneg_right u n)

lemma score_loss {q m d : ℕ} (north : Bool) {P : ℝ}
    (cost : ∀ diff, -P ≤ pairWeight d q m north diff) (x y : ℂ) :
    -P * ((‖x‖^2 + ‖y‖^2)/2) ≤ pairScore d q m north x y := by
  rw [sum_half_energy, mul_div_cancel_left₀ _ (by norm_num : (2:ℝ) ≠ 0), mul_add]
  exact add_le_add (mul_le_mul_of_nonneg_right (cost false) (sq_nonneg _))
    (mul_le_mul_of_nonneg_right (cost true) (sq_nonneg _))

lemma group_loss {q p m d : ℕ} (high : 310 ≤ m) (low : 13 ≤ q)
    (other : p = 0 ∨ 13 ≤ p) (eq : d ≠ 0 → d ≠ 40 → p = q)
    (deep : Prop) [Decidable deep] (near : ¬deep → 40 < d ∧ m < q) (x h y k : ℂ) :
    let P := if deep then 100 * ((m:ℝ)/13)^2 else 4;
    -(2*((q+p:ℕ):ℝ)) * (P * max (siteNorm x h) (siteNorm y k)) ≤ signedRow d q p m x h y k := by
  intro P
  let M := max (siteNorm x h) (siteNorm y k)
  have a : siteNorm x h ≤ M := le_max_left ..
  have b : siteNorm y k ≤ M := le_max_right ..
  unfold signedRow
  split
  next sep =>
    have dep : deep := by by_contra nd; have t := near nd; omega
    have hP : P = 100 * ((m:ℝ)/13)^2 := if_pos dep
    rw [hP, Nat.cast_add, mul_add, neg_add, add_mul]
    exact add_le_add (solo_loss high (.inr low) d x h a) (solo_loss high other d y k b)
  next pair =>
    have pq := eq (by omega) (by omega)
    subst p
    have c (n z : Bool) : -P ≤ pairWeight d q m n z := by
      dsimp only [P]
      split
      · have hp := penalty_cap high low
        linarith only [hp, pair_loss d q m n z]
      next u => exact pair_loss_small (by omega) (near u).2 d n z
    have r := add_le_add (score_loss true (c true) x y) (score_loss false (c false) h k)
    have pp : 0 ≤ P := by unfold P; split <;> positivity
    have ma := mul_le_mul_of_nonneg_left (add_le_add a b) pp
    change -(2*((q+q:ℕ):ℝ)) * (P * M) ≤ _
    rw [Nat.cast_add]
    apply le_trans _ (mul_le_mul_of_nonneg_left r (by positivity : (0:ℝ) ≤ 4*q))
    dsimp only [siteNorm] at ma
    linarith only [mul_le_mul_of_nonneg_left ma (Nat.cast_nonneg q)]

end
end SphericalDesigns.Construction.Staggered
