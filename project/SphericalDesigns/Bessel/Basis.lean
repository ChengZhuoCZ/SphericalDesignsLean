import SphericalDesigns.Bessel.Jets
import SphericalDesigns.RadialNormalization

/-! Bonnet recurrence, parity and orthogonal normalization on [-1,1]. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000

def P (j : ℕ) : ℝ → ℝ := rawWave 0 j
def dim (j : ℕ) : ℝ := 2*(j:ℝ)+1
def sign (m : ℕ) : ℝ := if sineParity m then -1 else 1
def orders (m N : ℕ) := (range (N+1)).filter (fun j => sineParity j = sineParity m)
def active (m N : ℕ) := (orders m N).filter (fun j => m ≤ j)

lemma mem_orders {m N j : ℕ} : j ∈ orders m N ↔ j ≤ N ∧ sineParity j = sineParity m := by
  simp [orders,Nat.lt_succ_iff]

lemma mem_active {m N j : ℕ} :
    j ∈ active m N ↔ (j ≤ N ∧ sineParity j = sineParity m) ∧ m ≤ j := by
  rw [active,mem_filter,mem_orders]

lemma parity_add (n k : ℕ) : sineParity (n+k) = (sineParity n ^^ sineParity k) := by
  induction k with
  | zero => simp [sineParity]
  | succ k ih =>
    rw [← Nat.add_assoc,sineParity,ih,sineParity]
    cases sineParity n <;> cases sineParity k <;> rfl

lemma sign_sq (n : ℕ) : sign n ^ 2 = 1 := by unfold sign; split <;> norm_num
lemma sign_add (n k : ℕ) : sign (n+k) = sign n * sign k := by
  unfold sign
  rw [parity_add]
  cases sineParity n <;> cases sineParity k <;> norm_num

lemma neg_pow (n : ℕ) : (-1:ℝ)^n = sign n := by
  induction n with
  | zero => norm_num [sign,sineParity]
  | succ n ih => rw [pow_succ,ih,sign_add]; rfl

lemma sign_step (n : ℕ) : sign (n+1) = -sign n := by rw [sign_add]; change _ * (-1:ℝ) = _; ring

lemma dim_pos (j : ℕ) : 0 < dim j := by unfold dim; positivity

@[fun_prop] lemma continuous_P (j : ℕ) : Continuous (P j) := Polynomial.continuous _

@[simp] lemma P_zero (x : ℝ) : P 0 x = 1 := raw0 x
@[simp] lemma P_one (x : ℝ) : P 1 x = x := raw1 x

lemma recurrence (j : ℕ) (x : ℝ) :
    ((j:ℝ)+2)*P (j+2) x = (2*j+3)*x*P (j+1) x-((j:ℝ)+1)*P j x := by
  have h := raw_bonnet 0 j x
  simp only [Nat.zero_add,Nat.cast_zero,zero_add,mul_zero] at h
  unfold P
  linarith only [h]

lemma parity_P (j : ℕ) (x : ℝ) : P j (-x) = sign j * P j x := by
  induction j using Nat.twoStepInduction with
  | zero => simp [sign,sineParity]
  | one => simp [sign,sineParity]
  | more j a b =>
    apply mul_left_cancel₀ (by positivity : (j:ℝ)+2 ≠ 0)
    rw [recurrence j (-x),a,b,show j+2=j+1+1 by omega,sign_step (j+1),sign_step]
    linarith only [congrArg (fun z => sign j*z) (recurrence j x)]

lemma parity_wave (j : ℕ) (x : ℝ) :
    wave (sineParity j) (-x) = sign j * wave (sineParity j) x := by
  unfold sign wave
  cases sineParity j <;> simp

lemma parity_test (m p : ℕ) (x z : ℝ) : test m p x (-z) = sign m * test m p x z := by
  rw [test,test,mul_neg,parity_wave,sign_add,_root_.neg_pow,neg_pow]
  linear_combination (sign m * z^p * wave (sineParity (m+p)) (B*x*z)) * sign_sq p

def prod (f g : ℝ → ℝ) := ∫ z in (-1:ℝ)..1, f z*g z

lemma prod_rad (j l : ℕ) : prod (P j) (P l) = radInn 0 j l := by
  simp [prod,radInn,radProd,W,P]

lemma offDiagonal {j l : ℕ} (h : j ≠ l) : prod (P j) (P l) = 0 := by
  rw [prod_rad]
  cases j with
  | zero =>
    cases l with
    | zero => contradiction
    | succ l => rw [radInn_comm]; exact radInn_zero_succ _
  | succ j =>
    cases l with
    | zero => exact radInn_zero_succ _
    | succ l => exact radInn_distinct _ _ _ (by omega)

lemma diagonal (j : ℕ) : prod (P j) (P j) = 2/dim j := by
  rw [prod_rad]
  exact base_diag j

end
end SphericalDesigns.Construction.Bessel
