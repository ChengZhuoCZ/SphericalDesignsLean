import SphericalDesigns.Dense.Word
import Mathlib.Algebra.Order.Ring.Abs

/-! A batch can have arbitrary length and need not have a square shape.
It is its Gram matrix that is used. -/
namespace SphericalDesigns.Dense
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192
variable {d n u x : ℕ} {bs : List Batch}

abbrev Column := ℕ → ℤ
abbrev Square := ℕ → ℕ → ℤ

def unpack (n x i : ℕ) := if i < n then Dense.entry n i x else 0
def columns (bs : List Batch) : List Column := bs.flatMap fun b => b.cols.map (unpack b.lim)
def gram (xs : List Column) (u i : ℕ) : ℤ := (xs.map fun x => x u * x i).sum

lemma gram_append (xs ys : List Column) (u i : ℕ) :
    gram (xs ++ ys) u i = gram xs u i + gram ys u i := by simp [gram]

lemma unpack_le (n x i : ℕ) : |unpack n x i| ≤ 2^112 := by
  unfold unpack; split
  · exact bound_entry ..
  · norm_num

lemma sum_shift (s : List ℕ) : ((Nat.shiftLeft (sumNat s) 112 : ℕ):ℤ) =
    (sumNat s:ℤ)*2^112 := by
  change ((sumNat s <<< 112 : ℕ):ℤ) = _
  rw [Nat.shiftLeft_eq];push_cast;rfl

lemma squares_eq {s : List ℕ} (h : n ≤ d) (a : s.all (fits n) = true) (m : u < n) :
    (squares s (Dense.stripe n) (256*u) : ℤ) - (sumNat s:ℤ)*2^112 =
    zword 256 d (gram (s.map (unpack n)) u) := by
  induction s with
  | nil => simp [squares,sumNat,gram,zword]
  | cons x s ih =>
    rw [List.all_cons,Bool.and_eq_true] at a
    have e : (x:ℤ) = zword 256 d (unpack n x) :=
      (reconstruct a.1).trans (word_pad h _)
    have v : unpack n x u = (bits (256*u) (x+Dense.stripe n):ℤ) - 2^112 := by
      rw [unpack,if_pos m,Dense.entry,bias];push_cast;rfl
    have c : gram ((x::s).map (unpack n)) u =
        fun j => unpack n x u * unpack n x j + gram (s.map (unpack n)) u j := by
      funext j;simp [gram]
    change (((bits (256*u) (x+Dense.stripe n)*x+
        squares s (Dense.stripe n) (256*u):ℕ):ℤ) - ((x+sumNat s:ℕ):ℤ)*2^112) = _
    rw [c,← zadd,← zsmul,←e,←ih a.2,v]
    push_cast
    ring

lemma high_zeros (s : List ℕ) (h : n ≤ u) (i : ℕ) :
    gram (s.map (unpack n)) u i = 0 := by
  induction s with
  | nil => simp [gram]
  | cons x s ih =>
    change unpack n x u * unpack n x i + gram (s.map (unpack n)) u i = _
    rw [ih,unpack,if_neg (not_lt.mpr h),zero_mul,add_zero]

theorem factor_eq (h : bs.all (blockFits d) = true) (u : ℕ) :
    factorRow bs u = zword 256 d (gram (columns bs) u) := by
  have r : ∀ l, factorRow l u = (pieces l u:ℤ) - (used l u:ℤ)*2^112 := by
    intro l
    change (pieces l u:ℤ) - ((Dense.used l u <<< 112:ℕ):ℤ) = _
    rw [Nat.shiftLeft_eq];push_cast;rfl
  induction bs with
  | nil => simp [factorRow,pieces,used,gram,columns,zword];rfl
  | cons b bs ih =>
    rw [List.all_cons,Bool.and_eq_true] at h
    obtain ⟨l,t⟩ := Bool.and_eq_true _ _ |>.mp h.1
    have j := Nat.ble_eq.mp l
    have e : gram (columns (b::bs)) u =
        fun i => gram (b.cols.map (unpack b.lim)) u i + gram (columns bs) u i := by
      funext i;rw [columns,List.flatMap_cons,gram_append];rfl
    rw [r,e,← zadd,←ih h.2,r]
    change (((bif Nat.ble b.lim u then pieces bs u else
      squares b.cols (Dense.stripe b.lim) (256*u) + pieces bs u : ℕ):ℤ) -
      ((bif Nat.ble b.lim u then used bs u else sumNat b.cols+used bs u:ℕ):ℤ)*2^112) = _
    by_cases a : b.lim ≤ u
    · rw [Nat.ble_eq.mpr a]
      simp [zword,high_zeros _ a]
    · have f : Nat.ble b.lim u = false := Bool.eq_false_iff.mpr (mt Nat.ble_eq.mp a)
      rw [f,←squares_eq j t (lt_of_not_ge a)]
      simp only [Bool.cond_false,Nat.cast_add]
      ring

lemma length_eq (bs : List Batch) : (columns bs).length = Dense.length bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    change (b.cols.map (unpack b.lim) ++ columns bs).length = b.cols.length + Dense.length bs
    rw [List.length_append,List.length_map,ih]

theorem gram_bound (h : factorFit d bs = true) (i j : ℕ) :
    |gram (columns bs) i j| ≤ 2^233 := by
  have q : (columns bs).length ≤ 512 := by
    rw [length_eq]
    exact Nat.ble_eq.mp (Bool.and_eq_true _ _ |>.mp h).2
  have aux (l : List Column) (a : ∀ x ∈ l, ∀ k, |x k| ≤ 2^112) :
      |gram l i j| ≤ (l.length:ℤ)*2^224 := by
    induction l with
    | nil => simp [gram]
    | cons x xs ih =>
      have p := ih (fun y hy => a y (List.mem_cons_of_mem _ hy))
      have f : |x i*x j| ≤ 2^224 := by
        rw [abs_mul]
        exact (mul_le_mul (a x (by simp) _) (a x (by simp) _) (abs_nonneg _) (by positivity)).trans
          (by norm_num)
      change |x i*x j + gram xs i j| ≤ _
      rw [List.length_cons]
      push_cast
      exact (abs_add_le ..).trans ((add_le_add f p).trans (by ring_nf;exact le_rfl))
  refine (aux _ ?_).trans ((mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr q)
    (by norm_num : (0:ℤ) ≤ 2^224)).trans (by norm_num))
  intro x hx k
  simp only [columns,List.mem_flatMap,List.mem_map] at hx
  obtain ⟨_,_,_,_,rfl⟩ := hx
  exact unpack_le ..

end
end SphericalDesigns.Dense
