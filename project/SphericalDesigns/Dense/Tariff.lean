import SphericalDesigns.Longitude.Polygon
import SphericalDesigns.Dense.Schema

/-! Per-order weights on staggered pairs of congruent polygons.
Order zero is included and paid for by both meridian means. -/
namespace SphericalDesigns.Dense
open Construction.Staggered
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

def cheap (q m : ℕ) : Prop :=
  if q=13 then m ≤ 6 else 100*m ≤ (if q=15 then 19 else 22)*q
def dual (q m : ℕ) : Prop :=
  q ≠ 13 ∧ 100*m < (100-(if q=15 then 19 else 22))*q
def nextTo (q m : ℕ) : Prop :=
  if q=13 then m ≤ 19 else 100*m ≤ (100+(if q=15 then 19 else 22))*q

instance (q m : ℕ) : Decidable (cheap q m) := by unfold cheap;infer_instance
instance (q m : ℕ) : Decidable (dual q m) := by unfold dual;infer_instance
instance (q m : ℕ) : Decidable (nextTo q m) := by unfold nextTo;infer_instance

def rates (north : Bool) : Rates :=
  if north then ⟨0.27,0.39,100⟩ else ⟨0.13,0.16,100⟩

lemma rates_valid (n : Bool) : (rates n).Valid := by
  cases n <;> norm_num [rates,Rates.Valid] <;> constructor <;> norm_num

def cost (q m : ℕ) (north diff : Bool) : ℝ :=
  if cheap q m then 0.6 else
  if dual q m then (if diff then -(rates north).loss else (rates north).avg)
  else if nextTo q m then -3.75 else -100*(paperPenalty m q:ℝ)

variable {m q r h : ℕ} {k : ℤ}

lemma pen_mono (q : ℕ) (w : m ≤ h) : (paperPenalty m q:ℝ) ≤ paperPenalty h q := by
  unfold paperPenalty rounded
  exact_mod_cast Nat.pow_le_pow_left (max_le_max le_rfl (Nat.sub_le_sub_right
    (Nat.div_le_div_right (by omega)) _)) 2

lemma threshold (q : ℕ) (w : m ≤ h) :
    (cheap q h → cheap q m) ∧ (dual q h → dual q m) ∧ (nextTo q h → nextTo q m) := by
  unfold cheap dual nextTo
  by_cases a : q=13 <;> by_cases b : q=15 <;> simp [a,b] <;> omega

lemma cost_mono (q : ℕ) (w : m ≤ h) (n d : Bool) : cost q h n d ≤ cost q m n d := by
  obtain ⟨x,y,z⟩ := threshold q w
  have b : -0.39 ≤ (if d then -(rates n).loss else (rates n).avg) ∧
      (if d then -(rates n).loss else (rates n).avg) ≤ (0.6:ℝ) := by
    cases n <;> cases d <;> norm_num [rates]
  have r := penalty_pos h q
  have a := pen_mono q w
  generalize e : (if d then -(rates n).loss else (rates n).avg) = c at b
  unfold cost;rw [e]
  split_ifs <;> first | exact le_rfl | solve_by_elim | linarith only [a,b.1,b.2,r]

lemma near_left (a : 13 ≤ q) (b : 2*r ≤ q) (u : cheap q r) :
    2*r < q ∧ (¬cheap q (q-r)) ∧ (¬dual q (q-r)) ∧ (¬nextTo q (2*q-r)) := by
  unfold cheap at u
  unfold cheap dual nextTo
  by_cases x : q=13 <;> by_cases y : q=15 <;> simp [x,y] at * <;> omega

lemma other_left (a : 13 ≤ q) (b : 2*r ≤ q) (u : ¬cheap q r) :
    0 < r ∧ ¬cheap q (q-r) ∧ ¬nextTo q (q+r) ∧ ¬dual q (q+r) := by
  unfold cheap at u
  unfold cheap dual nextTo
  by_cases x : q=13 <;> by_cases y : q=15 <;> simp [x,y] at * <;> omega

lemma cost_far (e : ¬nextTo q m) (n d : Bool) :
    cost q m n d = -100*(paperPenalty m q:ℝ) := by
  have : ¬cheap q m ∧ ¬dual q m := by
    unfold nextTo at e
    unfold cheap dual
    by_cases x : q=13 <;> by_cases y : q=15 <;> simp [x,y] at * <;> omega
  rw [cost,if_neg this.1,if_neg this.2,if_neg e]

lemma far_size (k : ℤ) (q r : ℕ) (t : 2 ≤ |k|) :
    2*q-r ≤ ((r:ℤ)+k*q).natAbs := by
  have j := mul_le_mul_of_nonneg_right t (Int.natCast_nonneg q)
  conv_rhs at j => rhs;rw [←abs_of_nonneg (Int.natCast_nonneg q)]
  rw [←abs_mul] at j
  have l := abs_sub ((r:ℤ)+k*q) (r:ℤ)
  rw [add_sub_cancel_left,abs_of_nonneg (Int.natCast_nonneg r),Int.abs_eq_natAbs ((r:ℤ)+k*q)] at l
  omega

lemma cost_nearest (a : 13 ≤ q) (b : 2*r ≤ q) (u : cheap q r)
    (hm : m = ((r:ℤ) + k*q).natAbs) (n d : Bool) :
    cost q m n d ≤ nearest k := by
  obtain ⟨lt,x,y,z⟩ := near_left a b u
  rw [nearest]
  split
  next e => simp [hm,e,cost,u];norm_num
  split
  next e =>
    have v : q-r ≤ m := by rcases e with e|e <;> rw [hm,e] <;> simp <;> omega
    refine (cost_mono q v n d).trans ?_
    rw [cost,if_neg x,if_neg y]
    split
    · norm_num
    · linarith only [penalty_pos (q-r) q]
  next e =>
    have t : 2 ≤ |k| := by rw [Int.abs_eq_natAbs];omega
    have v : 2*q-r ≤ m := hm.symm ▸ far_size k q r t
    rw [cost_far (fun f => z ((threshold q v).2.2 f)),hm]
    have y := paper_dominates (show 0 < q by omega) b k t
    linarith only [y,sq_nonneg (|(k:ℝ)|-1)]

end
end SphericalDesigns.Dense
