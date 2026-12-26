import SphericalDesigns.VerifiedDot.Radix

/-! Kronecker substitution for a real certificate reduced to integers.
This is a theorem about ordinary natural multiplication in the kernel. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 800000

variable {R n A B : ℕ} {f g : ℕ → ℕ}

lemma bounded_sum (f : ℕ → ℕ) (C : ℕ) (h : ∀ i < n, f i ≤ C) :
    ∑ i ∈ range n, f i ≤ n*C := by
  simpa only [sum_const,card_range,smul_eq_mul] using
    (sum_le_sum (s:=range n) (g:=fun _ => C) (fun i l => h i (mem_range.mp l)))

lemma no_carry (r : 1 < R) (fits : n*(A*B) < R-1)
    (hf : ∀ i < n, f i ≤ A) (hg : ∀ i < n, g i ≤ B) :
    ∑ i ∈ range n, f i * word R g i * R^(n-1-i) < R^(n-1) := by
  let L := fun i => f i * word R g i * R^(n-1-i)
  have bound (i : ℕ) (hi : i < n) : L i*(R-1) ≤ A*B*R^(n-1) := by
    have z := low_bound (f:=g) (n:=i) (M:=B) r (fun k h => hg k (by omega))
    have t : word R g i * (R-1) ≤ B*R^i := by omega
    have e : R^i * R^(n-1-i) = R^(n-1) := by rw [← pow_add,Nat.add_sub_of_le (by omega)]
    unfold L
    calc
      _ = f i * (word R g i * (R-1)) * R^(n-1-i) := by ring
      _ ≤ A * (B*R^i) * R^(n-1-i) := Nat.mul_le_mul_right _ (Nat.mul_le_mul (hf i hi) t)
      _ = A*B*(R^i*R^(n-1-i)) := by ring
      _ = _ := by rw [e]
  have u := bounded_sum _ _ bound
  rw [← sum_mul,← mul_assoc] at u
  have a := Nat.mul_lt_mul_of_pos_right fits (pow_pos (show 0 < R by omega) (n-1))
  rw [mul_comm (R-1)] at a
  exact Nat.lt_of_mul_lt_mul_right (u.trans_lt a)

theorem middle_exact (r : 1 < R) (fits : n*(A*B) < R-1)
    (hf : ∀ i < n, f i ≤ A) (hg : ∀ i < n, g i ≤ B) :
    digit R (revWord R f n * word R g n) (n-1) = ∑ i ∈ range n, f i * g i := by
  let rest := fun i => if h : i < n then (word_split R g h).choose else 0
  let L := fun i => f i * word R g i * R^(n-1-i)
  have one (i : ℕ) (hi : i ∈ range n) :
      f i * R^(n-1-i) * word R g n =
        L i + (f i*g i + f i*rest i*R)*R^(n-1) := by
    have h := mem_range.mp hi
    have eq : word R g n = word R g i + (g i + rest i*R)*R^i := by
      rw [show rest i = _ from dif_pos h]
      exact (word_split R g h).choose_spec
    rw [eq]
    have e : R^i * R^(n-1-i) = R^(n-1) := by rw [← pow_add,Nat.add_sub_of_le (by omega)]
    unfold L
    rw [← e]
    ring
  have d : ∑ i ∈ range n, f i * g i < R :=
    (bounded_sum _ _ (fun i l => Nat.mul_le_mul (hf i l) (hg i l))).trans_lt (by omega)
  rw [rev_sum,sum_mul,sum_congr rfl one,sum_add_distrib,← sum_mul,sum_add_distrib,← sum_mul]
  exact read_of_split r (no_carry r fits hf hg) d

/-- The small sum of the digits can be read without a separate loop. -/
lemma checksum (r : 1 < R) (h : ∀ i < n, f i ≤ A) (small : n*A < R-1) :
    word R f n % (R-1) = ∑ i ∈ range n, f i := by
  induction n with
  | zero => simp [word]
  | succ n ih =>
    have lo := ih (fun i l => h i (by omega)) (by rw [Nat.succ_mul] at small; omega)
    have e : R % (R-1) = 1 % (R-1) := by
      have p := Nat.add_mod_right 1 (R-1)
      rwa [show 1+(R-1)=R by omega] at p
    have full : ∑ i ∈ range (n+1), f i < R-1 := (bounded_sum f _ h).trans_lt small
    rw [word,Nat.add_mod,lo,Nat.mul_mod,Nat.pow_mod,e,← Nat.pow_mod,one_pow,
      ← Nat.mul_mod, mul_one]
    rw [sum_range_succ] at full ⊢
    rw [Nat.mod_eq_of_lt (show f n < R-1 by omega),Nat.mod_eq_of_lt full]

end SphericalDesigns.VerifiedDot
