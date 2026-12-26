import SphericalDesigns.SignedSamples
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! Average and divided half-difference of two powers. A positive
recurrence in the offset and squared separation controls all the
off-center monomials, without a division near the single site. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset
noncomputable section
set_option maxHeartbeats 1100000

def scale (s : ℝ) (i : Bool) := if i then s else 1
def pm (i : Bool) (u v : ℝ) := (u + (if i then -v else v))/2
def divided (s : ℝ) (i : Bool) (u v : ℝ) := pm i u v / scale s i

def power (δ s : ℝ) : ℕ → Bool → ℝ
  | 0, i => if i then 0 else 1
  | k+1, i => δ * power δ s k i + (if i then 1 else s^2) * power δ s k (!i)

lemma step (δ s : ℝ) (k : ℕ) (i : Bool) :
    power δ s (k+1) i = δ*power δ s k i + (if i then 1 else s^2)*power δ s k (!i) := by
  cases i <;> rfl

lemma power_id (δ s : ℝ) (k : ℕ) (i : Bool) :
    pm i ((δ+s)^k) ((δ-s)^k) = scale s i * power δ s k i := by
  induction k generalizing i with
  | zero => cases i <;> norm_num [scale,pm,power]
  | succ k ih =>
    have h := ih false
    have u := ih true
    cases i <;> rw [step,pow_succ,pow_succ] <;> simp only [pm,scale,Bool.false_eq_true,if_false,
      if_true,Bool.not_true,Bool.not_false] at h u ⊢
    · linarith only [congrArg (fun z => δ*z) h,congrArg (fun z => s*z) u]
    · linarith only [congrArg (fun z => δ*z) u,congrArg (fun z => s*z) h]

lemma power_eq (δ s : ℝ) (k : ℕ) (i : Bool) (hs : 0 < scale s i) :
    divided s i ((δ+s)^k) ((δ-s)^k) = power δ s k i := by
  rw [divided,power_id,mul_div_cancel_left₀ _ hs.ne']

variable {δ s z l u : ℝ}

lemma power_nonneg (h : 0 ≤ z) (k : ℕ) (i : Bool) : 0 ≤ power z s k i := by
  induction k generalizing i with
  | zero => simp only [power];split <;> norm_num
  | succ k ih =>
    rw [step]
    exact add_nonneg (mul_nonneg h (ih _)) (mul_nonneg (by split <;> positivity) (ih _))

lemma power_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) (hl : 0 ≤ l) (h : l ≤ u)
    (k : ℕ) (i : Bool) : power x l k i ≤ power y u k i := by
  induction k generalizing i with
  | zero => simp [power]
  | succ k ih =>
    rw [step,step]
    have e : (if i then (1:ℝ) else l^2) ≤ if i then 1 else u^2 := by
      split
      · exact le_rfl
      · exact pow_le_pow_left₀ hl h _
    exact add_le_add (mul_le_mul hxy (ih _) (power_nonneg hx ..) (hx.trans hxy))
      (mul_le_mul e (ih _) (power_nonneg hx ..) (by split <;> positivity))

lemma power_abs (h : |δ| ≤ z) (sp : 0 ≤ s) (su : s ≤ u) (k : ℕ) (i : Bool) :
    |power δ s k i| ≤ power z u k i := by
  have zp := (abs_nonneg _).trans h
  induction k generalizing i with
  | zero => simp only [power];split <;> simp
  | succ k ih =>
    rw [step,step]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul,abs_mul]
    apply add_le_add (mul_le_mul h (ih _) (abs_nonneg _) zp)
    have e : |(if i then (1:ℝ) else s^2)| ≤ if i then 1 else u^2 := by
      split
      · norm_num
      · rw [abs_of_nonneg (sq_nonneg _)]
        exact pow_le_pow_left₀ sp su _
    exact mul_le_mul e (ih _) (abs_nonneg _) (by split <;> positivity)

theorem shifted (h : |δ| ≤ z) (sp : 0 ≤ s) (su : s ≤ u) (k : ℕ) (i : Bool) :
    |power δ s k i - power 0 s k i| ≤ power z u k i - power 0 u k i := by
  have zp := (abs_nonneg _).trans h
  induction k generalizing i with
  | zero => simp [power]
  | succ k ih =>
    let q := fun a : ℝ => if i then 1 else a^2
    have sq : 0 ≤ q s := by unfold q;split <;> positivity
    have le : q s ≤ q u := by unfold q; split;exact le_rfl;exact pow_le_pow_left₀ sp su _
    simp only [step,zero_mul,zero_add,add_sub_assoc,←mul_sub]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg sq]
    exact add_le_add (mul_le_mul h (power_abs h sp su k i) (abs_nonneg _) zp)
      (mul_le_mul le (ih _) (abs_nonneg _) (sq.trans le))

end
end SphericalDesigns.Construction.Arc
