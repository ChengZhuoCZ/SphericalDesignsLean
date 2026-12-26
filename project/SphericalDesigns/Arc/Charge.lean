import SphericalDesigns.Arc.Plans

/-! Coarse bound on the change in a Taylor sample due to spectral
truncation. This requires no evaluation of Bessel functions. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset Bessel
noncomputable section
set_option maxHeartbeats 1300000

variable {z s η : ℝ} {k : ℕ} {i : Bool} {C : Box}

lemma power_hi (zp : 0 ≤ z) (sp : 0 ≤ s) (zs : z+s ≤ 1) (k : ℕ) (i : Bool) :
    power z s k i ≤ 2^k := by
  have t := power_mono zp (by linarith only [zs,sp] : z ≤ 1) sp
    (by linarith only [zs,zp] : s ≤ 1) k i
  refine t.trans ?_
  clear t
  induction k generalizing i with
  | zero => simp only [power];split <;> norm_num
  | succ k ih =>
    rw [step,pow_succ (2:ℝ) k]
    simp only [one_pow,ite_self,one_mul]
    linarith only [ih i,ih (!i)]

lemma pow_14 (h : k ≤ 14) : (2:ℝ)^k ≤ 10^5 :=
  (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) h).trans (by norm_num)

lemma b_hi (h : k ≤ 14) : b k ≤ 10^5 := by
  have bn : B ≤ 2 := by norm_num [B,Transition.inflation]
  have f : (1:ℝ) ≤ k.factorial := by exact_mod_cast Nat.factorial_pos k
  exact (div_le_self (pow_nonneg B_pos.le _) f).trans
    ((pow_le_pow_left₀ B_pos.le bn k).trans (pow_14 h))

lemma eps_bounds (e : Bool) : 0 ≤ epsilon e ∧ epsilon e ≤ 1/1000 := by
  cases e <;> norm_num [epsilon]

lemma charge_term (zp : 0 ≤ C.z) (sp : 0 ≤ C.u) (zs : C.z+C.u ≤ 1)
    (lb : 1/100 ≤ scale C.l i) (ee : 0 ≤ η ∧ η ≤ 1/1000) (h : k ≤ 14) :
    0 ≤ |C.g i k| + C.h i η k ∧ |C.g i k| + C.h i η k ≤ 10^12 := by
  have mp : 0 ≤ C.mid k i := by
    unfold Box.mid
    apply div_nonneg (add_nonneg (power_nonneg le_rfl _ _) (power_nonneg le_rfl _ _)) (by norm_num)
  have gp := mul_nonneg (b_pos k).le mp
  rw [Box.g,abs_of_nonneg gp,Box.h,Box.spread,←mul_add]
  rw [show C.mid k i + (power C.z C.u k i - C.mid k i + η*(C.z+C.u)^k / scale C.l i)
    = power C.z C.u k i + η*(C.z+C.u)^k / scale C.l i by ring]
  have ap := power_nonneg (s:=C.u) zp k i
  have t : 0 < scale C.l i := lt_of_lt_of_le (by norm_num) lb
  have en := mul_nonneg ee.1 (pow_nonneg (add_nonneg zp sp) k)
  have x := mul_le_mul ee.2 (pow_le_one₀ (add_nonneg zp sp) zs (n:=k))
    (pow_nonneg (add_nonneg zp sp) _) (by norm_num)
  have r := div_le_div₀ (by norm_num : (0:ℝ) ≤ 1/1000*1) x (by norm_num) lb
  have f : power C.z C.u k i + η*(C.z+C.u)^k/scale C.l i ≤ 10^6 := by
    linarith only [r,(power_hi zp sp zs k i).trans (pow_14 h)]
  have q := add_nonneg ap (div_nonneg en t.le)
  exact ⟨mul_nonneg (b_pos _).le q,
    (mul_le_mul (b_hi h) f q (by norm_num)).trans (by norm_num)⟩

lemma charge (zp : 0 ≤ C.z) (sp : 0 ≤ C.u) (zs : C.z+C.u ≤ 1)
    (lb : 1/100 ≤ scale C.l i) (e : Bool) :
    0 ≤ C.charge i (epsilon e) ∧ C.charge i (epsilon e) ≤ 10^20 := by
  have t (k : ℕ) (h : k ∈ count) := charge_term zp sp zs lb (eps_bounds e)
    (k:=k) (Nat.le_of_lt_succ (mem_range.mp h))
  constructor
  · exact sum_nonneg fun k h => (t k h).1
  · refine (sum_le_sum (fun k h => (t k h).2)).trans ?_
    norm_num [sum_const,count]

end
end SphericalDesigns.Construction.Arc

