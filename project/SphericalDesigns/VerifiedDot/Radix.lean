import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! A radix expansion used for certified matrix products. Only the
middle coefficient of a product is required. Ranges and absence of
carries are proved using natural-number arithmetic. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 700000

def word (R : ℕ) (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => word R f n + f n * R^n

def revWord (R : ℕ) (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => revWord R f n * R + f n

def digit (R X i : ℕ) : ℕ := X / R^i % R

variable {R n i M X : ℕ} {f : ℕ → ℕ}

lemma word_sum (R : ℕ) (f : ℕ → ℕ) (n : ℕ) :
    word R f n = ∑ i ∈ range n, f i * R^i := by
  induction n <;> simp [word,sum_range_succ, *]

lemma rev_sum (R : ℕ) (f : ℕ → ℕ) (n : ℕ) :
    revWord R f n = ∑ i ∈ range n, f i * R^(n-1-i) := by
  induction n with
  | zero => simp [revWord]
  | succ n ih =>
    rw [revWord,ih,sum_range_succ,sum_mul,Nat.add_sub_cancel,Nat.sub_self,pow_zero,mul_one]
    apply congrArg (· + f n)
    apply sum_congr rfl
    intro i hi
    have l := mem_range.mp hi
    rw [mul_assoc,← pow_succ,show n-1-i+1 = n-i by omega]

lemma low_bound (r : 1 < R) (h : ∀ i < n, f i ≤ M) :
    word R f n * (R-1) + M ≤ M*R^n := by
  induction n with
  | zero => simp [word]
  | succ n ih =>
    have p := ih (fun i l => h i (by omega))
    have t := Nat.mul_le_mul_right (R^n*(R-1)) (h n (by omega))
    have e : M*R^n*R = M*R^n + M*R^n*(R-1) := by
      exact (show M*R^n*R = M*R^n*(1+(R-1)) by rw [show 1+(R-1) = R by omega]).trans (by ring)
    rw [word,pow_succ]
    nlinarith only [p,t,e]

lemma word_lt (r : 1 < R) (h : ∀ i < n, f i < R) :
    word R f n < R^n := by
  have t := low_bound (M:=R-1) (n:=n) (f:=f) r (fun i l => by have := h i l; omega)
  by_contra! bad
  have p := Nat.mul_le_mul_right (R-1) bad
  rw [mul_comm (R-1)] at t
  omega

lemma word_split (R : ℕ) (f : ℕ → ℕ) (lt : i < n) :
    ∃ k, word R f n = word R f i + (f i + k*R)*R^i := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i = n
    · subst n
      exact ⟨0,by simp [word]⟩
    obtain ⟨k,e⟩ := ih (by omega)
    refine ⟨k + f n*R^(n-(i+1)),?_⟩
    rw [word,e]
    have a : R^(n-(i+1))*R*R^i = R^n := by
      rw [← pow_succ,← pow_add,show n-(i+1)+1+i = n by omega]
    calc
      _ = word R f i + (f i + k*R)*R^i + f n*(R^(n-(i+1))*R*R^i) := by rw [a]
      _ = _ := by ring

lemma read_of_split (r : 1 < R) {lo mid k : ℕ} (l : lo < R^i) (m : mid < R) :
    digit R (lo+(mid+k*R)*R^i) i = mid := by
  have rp : 0 < R := by omega
  rw [digit,Nat.add_mul_div_right _ _ (pow_pos rp _),Nat.div_eq_of_lt l,zero_add,
    Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt m]

lemma digit_word (r : 1 < R) (h : ∀ i < n, f i < R) (lt : i < n) :
    digit R (word R f n) i = f i := by
  obtain ⟨k,e⟩ := word_split R f lt
  rw [e]
  exact read_of_split r (word_lt r fun j l => h j (by omega)) (h i lt)

lemma word_digits (r : 1 < R) (X n : ℕ) : word R (digit R X) n = X % R^n := by
  induction n with
  | zero => simp [word,Nat.mod_one]
  | succ n ih =>
    have rp : 0 < R := by omega
    rw [word,ih,digit,pow_succ]
    have e := Nat.mod_add_div X (R^n)
    have a := Nat.mod_add_div (X/R^n) R
    have k : X = X%R^n + (X/R^n%R)*R^n + (X/R^n/R)*(R^n*R) := by
      calc
        _ = X%R^n + R^n*(X/R^n) := e.symm
        _ = _ := by nth_rw 1 [← a]; ring
    have d : X%R^n + (X/R^n%R)*R^n < R^n*R := by
      have p := Nat.mod_lt X (pow_pos rp n)
      have u := Nat.mul_le_mul_right (R^n) (Nat.succ_le_of_lt (Nat.mod_lt (X/R^n) rp))
      nlinarith only [p,u]
    conv_rhs => rw [k,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt d]

end SphericalDesigns.VerifiedDot
