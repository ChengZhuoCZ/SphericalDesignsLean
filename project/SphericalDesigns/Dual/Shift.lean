import SphericalDesigns.Triangle.Factor

/-! Multiplication of a triangular witness by a column of integers.
Padding a column on the left encodes the zero entries above the diagonal. -/
namespace SphericalDesigns.Construction.Dual
open Finset SphericalDesigns.VerifiedDot Triangle Moments
set_option maxHeartbeats 1800000
set_option maxRecDepth 24576
set_option exponentiation.threshold 2000

def digitY (Y i : ℕ) := signedLane 128 112 Y i
def column (n q X : ℕ) : ℤ :=
  (Nat.shiftLeft 1 (768*q) : ℤ) * collect 768 (n-q) 112 0 X

def step (n Y : ℕ) (L : Columns) (q : ℕ) : ℤ :=
  List.rec (motive:=fun _ => ℕ → ℤ) (fun _ => 0)
    (fun X _ tail s => digitY Y s * column n s X + tail (s+1)) L q

def actionFrom (L : Columns) (Y q i : ℕ) :=
  ∑ j ∈ range L.length, digitY Y (q+j) * Triangle.value ((L[j]?).getD 0) i (q+j)

def action (L : Columns) (Y i : ℕ) :=
  ∑ q ∈ range L.length, digitY Y q * Triangle.entry L i q

def normBlock (Y n : ℕ) := Gram.accum (fun i => digitY Y i ^ 2) n

lemma digit_bound (Y i : ℕ) : |digitY Y i| ≤ 2^112 := signedLane_bound ..

lemma col_word (n q X : ℕ) :
    column n q X = zword 768 n (fun k => Triangle.value X k q) := by
  rw [column,collect_eq (by decide),zword,zword]
  by_cases h : q ≤ n
  · have a : ∑ i ∈ range q, Triangle.value X i q*((2:ℤ)^768)^i = 0 :=
      sum_eq_zero fun i l => by
        rw [Triangle.value,if_neg (not_le.mpr (mem_range.mp l)),zero_mul]
    conv_rhs => arg 1;arg 1;rw [← Nat.add_sub_of_le h]
    rw [sum_range_add,a,zero_add,mul_sum]
    have e : (Nat.shiftLeft 1 (768*q):ℤ) = ((2:ℤ)^768)^q := by
      change (↑((1:ℕ) <<< (768*q)) : ℤ) = _
      rw [Nat.shiftLeft_eq,one_mul]
      push_cast
      rw [pow_mul]
      norm_num
    apply sum_congr rfl
    intro j _
    rw [Triangle.value,if_pos (Nat.le_add_right _ _),Nat.add_sub_cancel_left,add_zero,e,pow_add]
    ring
  · rw [Nat.sub_eq_zero_of_le (by omega : n ≤ q),range_zero,sum_empty,mul_zero]
    symm
    exact sum_eq_zero fun i l => by
      have := mem_range.mp l
      rw [Triangle.value,if_neg (by omega : ¬ q ≤ i),zero_mul]

lemma action_cons (L : Columns) (X Y q i : ℕ) :
    actionFrom (X::L) Y q i =
      digitY Y q * Triangle.value X i q + actionFrom L Y (q+1) i := by
  rw [actionFrom,List.length_cons,sum_range_succ',add_comm,actionFrom]
  simp only [List.getElem?_cons_zero,List.getElem?_cons_succ,Option.getD_some,add_zero]
  apply congrArg (digitY Y q * Triangle.value X i q + ·)
  exact sum_congr rfl fun k _ => by rw [show q+(k+1) = q+1+k by omega]

lemma step_word (n Y : ℕ) (L : Columns) (q : ℕ) :
    step n Y L q = zword 768 n (actionFrom L Y q) := by
  induction L generalizing q with
  | nil => simp [step,zword,actionFrom]
  | cons X xs ih =>
    change digitY Y q * column n q X + step n Y xs (q+1) = _
    rw [ih,col_word,zsmul,zadd]
    exact zcongr fun i _ => (action_cons ..).symm

theorem step_eq (n Y : ℕ) (L : Columns) : step n Y L 0 = zword 768 n (action L Y) := by
  rw [step_word]
  apply zcongr
  intro i _
  simp only [actionFrom,zero_add,action,Triangle.entry]

lemma action_bound {L : Columns} (h : L.length ≤ 1200) (Y i : ℕ) :
    |action L Y i| ≤ 2^236 := by
  unfold action Triangle.entry
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (2:ℤ)^112*2^112)
    (fun q _ => times (digit_bound Y q) (value_bound _ _ _))).trans ?_)
  rw [sum_const,card_range,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr h) (by positivity)).trans (by norm_num)

end SphericalDesigns.Construction.Dual
