import SphericalDesigns.ExactC313Left.Deterministic
import SphericalDesigns.SignedEnclosure
import Mathlib.Data.List.GetD
import Mathlib.Data.List.OfFn

namespace SphericalDesigns.ExactC313Left
open GramCertificate Finset
open scoped BigOperators
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000
noncomputable section

lemma signedDot_ofFn {n : ℕ} (a b w : Fin n → ℤ) :
    signedDot (List.ofFn a) (List.ofFn b) (List.ofFn w) = ∑ k, w k*a k*b k := by
  induction n with
  | zero => simp [signedDot]
  | succ n ih => simp only [List.ofFn_succ, signedDot, Fin.sum_univ_succ,ih]

lemma plainDot_ofFn {n : ℕ} (a b : Fin n → ℤ) :
    plainDot (List.ofFn a) (List.ofFn b) = ∑ k, a k*b k := by
  induction n with
  | zero => simp [plainDot]
  | succ n ih => simp only [List.ofFn_succ,plainDot,Fin.sum_univ_succ,ih]

lemma vecOfFn (l : List ℤ) {n : ℕ} (len : l.length=n) :
    List.ofFn (fun i : Fin n => l.getD i 0) = l := by
  subst n
  simpa only [List.getD_eq_getElem _ _ (Fin.isLt _)] using List.ofFn_getElem l

def Ai (k : Fin 652) (i : Fin 21) := (col i).getD k 0
def Ki (i j : Fin 21) := (kNew i).getD j 0
def Wi (k : Fin 652) := signs.getD k 0
theorem len_col (i : Fin 21) : (col i).length=652 := by fin_cases i <;> decide
theorem len_K (i : Fin 21) : (kNew i).length=21 := by fin_cases i <;> decide
theorem len_w : signs.length=652 := by decide
lemma arr_A (i : Fin 21) : List.ofFn (fun k => Ai k i)=col i := vecOfFn _ (len_col i)
lemma arr_K (i : Fin 21) : List.ofFn (Ki i)=kNew i := vecOfFn _ (len_K i)
lemma arr_W : List.ofFn Wi=signs := vecOfFn _ len_w

lemma detEntry_sum (i j : Fin 21) :
    detEntry i j = (∑ k, Wi k * Ai k i * Ai k j) - (∑ k, Ki i k*Ki j k) -
      (if i=j then shift else 0) := by
  unfold detEntry
  rw [←arr_A i,←arr_A j,←arr_W,←arr_K i,←arr_K j,signedDot_ofFn,plainDot_ofFn]
  by_cases h : i=j
  · subst j; simp
  · have h' : (i:ℕ)≠(j:ℕ) := fun e => h (Fin.ext e)
    simp [h,h']

lemma sum_abs_row (i : Fin 21) : ∑ j : Fin 21, (detEntry i j).natAbs = rowAbs i := by
  change (∑ j : Fin 21, (fun k : ℕ => (detEntry i k).natAbs) j) = rowAbs i
  rw [Finset.sum_fin_eq_sum_range]
  norm_num [Finset.sum_range_succ,rowAbs]

def Ar (k : Fin 652) (i : Fin 21) : ℝ := Ai k i
def Kr (i j : Fin 21) : ℝ := Ki i j
def wr (k : Fin 652) : ℝ := Wi k

lemma gram_entry_real (i j : Fin 21) :
    (detEntry i j : ℝ)=signedGram wr Ar i j-gram Kr i j-(if i=j then (shift:ℝ) else 0) := by
  rw [detEntry_sum]
  unfold signedGram gram wr Ar Kr
  push_cast;split_ifs <;> rfl

lemma real_rows (i : Fin 21) :
    (∑ j : Fin 21, |signedGram wr Ar i j-gram Kr i j-(if i=j then (shift:ℝ) else 0)|) ≤ 2639841977366 := by
  simp_rw [←gram_entry_real,←Int.cast_abs,←Nat.cast_natAbs,←Nat.cast_sum,sum_abs_row]
  exact_mod_cast certified_rows i.isLt
theorem colSq_0 : plainDot (col 0) (col 0)=133717710765057059869110 := by decide
theorem colSq_1 : plainDot (col 1) (col 1)=163618349215148723201737 := by decide
theorem colSq_2 : plainDot (col 2) (col 2)=149926937226000007325404 := by decide
theorem colSq_3 : plainDot (col 3) (col 3)=164545149944687213691796 := by decide
theorem colSq_4 : plainDot (col 4) (col 4)=154870118078479064918841 := by decide
theorem colSq_5 : plainDot (col 5) (col 5)=165520739739738745613391 := by decide
theorem colSq_6 : plainDot (col 6) (col 6)=157920744471081390954017 := by decide
theorem colSq_7 : plainDot (col 7) (col 7)=166514749597678179271331 := by decide
theorem colSq_8 : plainDot (col 8) (col 8)=160251510472021066202575 := by decide
theorem colSq_9 : plainDot (col 9) (col 9)=167520483564824589813408 := by decide
theorem colSq_10 : plainDot (col 10) (col 10)=162210162934065239190549 := by decide
theorem colSq_11 : plainDot (col 11) (col 11)=168530448060052698682919 := by decide
theorem colSq_12 : plainDot (col 12) (col 12)=163955907852479357188998 := by decide
theorem colSq_13 : plainDot (col 13) (col 13)=169534196624125749472590 := by decide
theorem colSq_14 : plainDot (col 14) (col 14)=165552391045456230273863 := by decide
theorem colSq_15 : plainDot (col 15) (col 15)=170544477948423937259232 := by decide
theorem colSq_16 : plainDot (col 16) (col 16)=167050922911896226586171 := by decide
theorem colSq_17 : plainDot (col 17) (col 17)=171544071286611384382552 := by decide
theorem colSq_18 : plainDot (col 18) (col 18)=168468609407364151040999 := by decide
theorem colSq_19 : plainDot (col 19) (col 19)=172543886776643579892695 := by decide
theorem colSq_20 : plainDot (col 20) (col 20)=169824529111866165198133 := by decide
def colSq (i : Fin 21) : ℤ := plainDot (col i) (col i)
theorem frobNumer : (∑ i, colSq i) ≤ (1853150316902:ℤ)^2 := by
  change (∑ i : Fin 21, (fun k : ℕ => plainDot (col k) (col k)) i) ≤ _
  rw [Finset.sum_fin_eq_sum_range]
  norm_num [Finset.sum_range_succ,colSq_0,colSq_1,colSq_2,colSq_3,colSq_4,colSq_5,colSq_6,colSq_7,colSq_8,colSq_9,colSq_10,colSq_11,colSq_12,colSq_13,colSq_14,colSq_15,colSq_16,colSq_17,colSq_18,colSq_19,colSq_20]
lemma arFrob : (∑ k, ∑ i, (Ar k i)^2) ≤ (1853150316902:ℝ)^2 := by
  have eqc (i : Fin 21) : colSq i = ∑ k, (Ai k i)^2 := by
    unfold colSq;rw [←arr_A i,plainDot_ofFn];simp [sq]
  have h := frobNumer
  simp_rw [eqc] at h
  rw [Finset.sum_comm]
  unfold Ar
  exact_mod_cast h

lemma actual_sign (k : Fin 652) : wr k = 1 ∨ wr k = -1 := by
  have hs : signs.all (fun z : Int => z==1 || z== -1)=true := by decide
  have hm : Wi k ∈ signs := by rw [←arr_W]; exact List.mem_ofFn.mpr ⟨k,rfl⟩
  have h := (List.all_eq_true.mp hs) _ hm
  simp only [Bool.or_eq_true,beq_iff_eq] at h
  unfold wr
  rcases h with h|h <;> simp [h]

/-- For the deterministic m=293 left endpoint at t=313 of the [293,313] group, *every*
real 652-by-21 array in the certified dyadic cells has this signed spectral
lower bound. The only remaining input here is membership of the true
associated-Legendre samples in those cells. -/
theorem real_enclosed_endpoint (v : Fin 652 → Fin 21 → ℝ)
    (hv : ∀ k i, |1099511627776 * v k i - Ar k i| ≤ 2)
    (x : Fin 21 → ℝ) (hx : (∑ i, (x i)^2)=1) :
    (3:ℝ)/500 < ∑ k, wr k*(∑ i, v k i*x i)^2 := by
  let E := fun k i => 1099511627776*v k i-Ar k i
  have he := frobenius_of_entrywise E 2 hv
  have he' : (∑ k, ∑ i, (E k i)^2) ≤ (236:ℝ)^2 := he.trans (by norm_num)
  have hh := true_signed_gram_on_unit wr Ar E Kr (shift:ℝ) 2639841977366 1853150316902 236
    actual_sign (by norm_num) (by norm_num) arFrob he' real_rows x hx
  have e (k : Fin 652) : (∑ i, (Ar k i + E k i)*x i) = 1099511627776 * ∑ i, v k i*x i := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; dsimp [E];ring
  simp_rw [e,mul_pow] at hh
  have extc (k : Fin 652) : wr k*(1099511627776^2*(∑ i, v k i*x i)^2) =
      (1099511627776:ℝ)^2*(wr k*(∑ i, v k i*x i)^2) := by ring
  simp_rw [extc,←Finset.mul_sum] at hh
  norm_num [shift] at hh
  linarith
end
end SphericalDesigns.ExactC313Left
