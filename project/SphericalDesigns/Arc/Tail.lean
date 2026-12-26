import SphericalDesigns.Arc.Charge
import SphericalDesigns.Arc.Budget

/-! Control of both errors in a physical Taylor row. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel
noncomputable section
set_option maxRecDepth 8192
set_option maxHeartbeats 1400000

variable {d : ℕ} {i : Bool}

lemma minScale (h : d < 304) (nz : ¬ (d = 0 ∧ i)) :
    1/100 ≤ (leastScale d:ℝ) ∧ (leastScale d:ℝ) ≤ scale (box d).l i := by
  obtain ⟨a,b,_⟩ := budgets ⟨d,h⟩
  have v := (Rat.cast_le (K:=ℝ)).mpr a
  push_cast at v
  refine ⟨v,?_⟩
  cases i
  · exact (show (leastScale d:ℝ) ≤ 1 by exact_mod_cast b)
  · have t : d ≠ 0 := by simpa using nz
    rw [leastScale,if_neg t];exact le_rfl

lemma admissible_box (h : d < 304) :
    0 ≤ (box d).z ∧ 0 ≤ (box d).u ∧ (box d).z+(box d).u ≤ 1 ∧ 0 ≤ (box d).t := by
  obtain ⟨_,_,p,q,_⟩ := budgets ⟨d,h⟩
  obtain ⟨_,_,_,_,_,t,f,_⟩ := scales ⟨d,h⟩
  have z := (Rat.cast_le (K:=ℝ)).mpr t
  push_cast at z
  simp only [box]
  exact ⟨by exact_mod_cast p,by exact_mod_cast q,by linarith only [z],by exact_mod_cast f.le⟩

lemma first_cap (e : Bool) : (1+epsilon e)*b 15 ≤ 1/10^12 := by
  cases e <;> norm_num [epsilon,b,B,Transition.inflation,Nat.factorial]

lemma mult_cap (e : Bool) (m : ℕ) {t : ℝ} (p : 0 ≤ t) :
    multiplier m 15 (|t|+1) e ≤ 18+1001/1000*t := by
  have bp := B_pos
  unfold multiplier Bessel.factor
  rw [abs_of_nonneg p,abs_of_nonneg (by positivity : 0 ≤ t+1)]
  split
  · linarith only [p]
  · refine (div_le_self (by positivity) (by linarith only [Nat.cast_nonneg (α:=ℝ) m])).trans ?_
    norm_num [B,Transition.inflation]
    linarith

theorem tail_bounds (h : d < 304) (nz : ¬ (d = 0 ∧ i)) (m : ℕ) (e : Bool) :
    0 ≤ (box d).tail i (epsilon e) m e ∧
    (box d).tail i (epsilon e) m e ≤ (tailQ d:ℝ) := by
  obtain ⟨p,q,t,f⟩ := admissible_box h
  obtain ⟨l,u⟩ := minScale h nz
  have ps : 0 < (leastScale d:ℝ) := lt_of_lt_of_le (by norm_num) l
  have ss := ps.trans_le u
  obtain ⟨a,bn⟩ := charge p q t (l.trans u) e
  have x := pow_nonneg (add_nonneg p q) 15
  have y := multiplier_pos m 15 (|(box d).t|+1) e
  have ep := (eps_bounds e).1
  have z := mul_nonneg (mul_nonneg (add_nonneg zero_le_one ep) (b_pos 15).le) x
  rw [Box.tail]
  refine ⟨add_nonneg (div_nonneg (mul_nonneg z y) ss.le) (mul_nonneg a (by norm_num)),?_⟩
  unfold tailQ;push_cast
  refine add_le_add ?_ (by linarith only [bn])
  have A := mul_le_mul_of_nonneg_right (first_cap e) x
  have D := mul_le_mul A (mult_cap e m f) y (z.trans A)
  exact div_le_div₀ ((mul_nonneg z y).trans D) D ps u

end
end SphericalDesigns.Construction.Arc

