import SphericalDesigns.Gram.Sizes

/-! Triangular integer factors. Six columns share a word in the input
file. The corresponding positions are 768 bits apart. Only the low
113 bits after shifting are read for each signed entry. -/
namespace SphericalDesigns.Construction.Triangle
open Finset SphericalDesigns.VerifiedDot Moments
set_option maxHeartbeats 1500000
set_option maxRecDepth 24576
set_option exponentiation.threshold 1800

abbrev Columns := List ℕ

def six (X : ℕ) : Columns :=
  [X,X >>> 128,X >>> 256,X >>> 384,X >>> 512,X >>> 640]

def expand (L : List ℕ) : Columns := L.flatMap six

def value (X u q : ℕ) : ℤ :=
  if q ≤ u then signedLane 768 112 X (u-q) else 0

def entry (L : Columns) (u q : ℕ) := value ((L[q]?).getD 0) u q

def prodFrom (L : Columns) (u v s : ℕ) :=
  ∑ k ∈ range L.length, value ((L[k]?).getD 0) u (s+k)*value ((L[k]?).getD 0) v (s+k)

def prod (L : Columns) (u v : ℕ) :=
  ∑ q ∈ range L.length, entry L u q*entry L v q

def term (X u n q : ℕ) : ℤ :=
  if q ≤ u then
    let t := Nat.shiftRight X (Nat.mul 768 (Nat.sub u q))
    let a := (Nat.mod t (2^113):ℤ) - 2^112
    if a = 0 then 0 else a * collect 768 n 112 0 t
  else 0

def scan (u n : ℕ) (L : Columns) (s : ℕ) : ℤ :=
  List.rec (motive:=fun _ => ℕ → ℤ) (fun _ => 0)
    (fun X _ tail k => if k ≤ u then term X u n k + tail (k+1) else 0) L s

variable {L : Columns} {u q i k s : ℕ}

lemma value_bound (X u q : ℕ) : |value X u q| ≤ 2^112 := by
  unfold value
  split
  · exact signedLane_bound ..
  · norm_num

lemma value_shift (X b j : ℕ) :
    signedLane 768 112 (X >>> (768*b)) j = signedLane 768 112 X (j+b) := by
  rw [signedLane,signedLane,lane,lane,digit_shift]

lemma first_value (X : ℕ) :
    (Nat.mod X (2^113):ℤ)-2^112 = signedLane 768 112 X 0 := by
  rw [signedLane,lane,digit,pow_zero,Nat.div_one,
    Nat.mod_mod_of_dvd _ (pow_dvd_pow (2:ℕ) (by decide : 112+1 ≤ 768))]
  rfl

lemma term_eq (X u n q : ℕ) :
    term X u n q = zword 768 n (fun j => value X u q*value X (u+j) q) := by
  by_cases h : q ≤ u
  · rw [term,if_pos h]
    dsimp only
    change (if (Nat.mod (X >>> (768*(u-q))) (2^113):ℤ)-2^112 = 0 then 0 else
      ((Nat.mod (X >>> (768*(u-q))) (2^113):ℤ)-2^112)*
        collect 768 n 112 0 (X >>> (768*(u-q)))) = _
    rw [first_value,value_shift,zero_add]
    rw [show ∀ a b : ℤ, (if a = 0 then 0 else a*b) = a*b by
      intro a b;split;next t => rw [t,zero_mul]
      rfl]
    rw [collect_eq (by decide),zsmul]
    exact zcongr fun j _ => by
      rw [add_zero,value_shift,value,if_pos h,value,if_pos (by omega : q ≤ u+j),
        show j + (u-q) = u+j-q by omega]
  · simp [term,value,h,zword]

lemma prodFrom_cons (L : Columns) (X u v s : ℕ) :
    prodFrom (X::L) u v s = value X u s*value X v s + prodFrom L u v (s+1) := by
  rw [prodFrom,List.length_cons,sum_range_succ',add_comm,prodFrom]
  simp only [List.getElem?_cons_zero,List.getElem?_cons_succ,Option.getD_some,add_zero]
  apply congrArg (value X u s*value X v s + ·)
  exact sum_congr rfl fun k _ => by rw [show s+(k+1) = s+1+k by omega]

lemma prodFrom_zero (L : Columns) (u v s : ℕ) (h : u < s) : prodFrom L u v s = 0 := by
  apply sum_eq_zero
  intro k _
  rw [value,if_neg (by omega : ¬s+k ≤ u),zero_mul]

lemma scan_eq (L : Columns) (u n s : ℕ) :
    scan u n L s = zword 768 n (fun j => prodFrom L u (u+j) s) := by
  induction L generalizing s with
  | nil => simp [scan,zword,prodFrom]
  | cons X xs ih =>
    change (if s ≤ u then term X u n s + scan u n xs (s+1) else 0) = _
    split
    · rw [term_eq,ih,zadd]
      exact zcongr fun j _ => (prodFrom_cons ..).symm
    · next h => simp [prodFrom_zero _ _ _ _ (lt_of_not_ge h),zword]

theorem product_row (L : Columns) (u n : ℕ) :
    scan u n L 0 = zword 768 n (fun j => prod L u (u+j)) := by
  rw [scan_eq]
  simp only [prodFrom,prod,entry,zero_add]

lemma prod_bound (h : L.length ≤ 1200) (u v : ℕ) : |prod L u v| ≤ 2^236 := by
  unfold prod entry
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (2:ℤ)^112*2^112)
    (fun k _ => times (value_bound _ _ _) (value_bound _ _ _))).trans ?_)
  rw [sum_const,card_range,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr h) (by positivity)).trans (by norm_num)

end SphericalDesigns.Construction.Triangle
