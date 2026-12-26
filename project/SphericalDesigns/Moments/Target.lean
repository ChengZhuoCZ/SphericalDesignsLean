import SphericalDesigns.Moments.Precision

/-! Integer rows of the two-endpoint target including both weights.
The common scale of the row is 10¹³³ (m+1)². -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure Bessel Transition
set_option maxHeartbeats 1900000
set_option maxRecDepth 24576

abbrev Family := Fin 4 → ℕ → Lines
def pc (r : Fin 4) : ℤ := ![350,900,365,440] r
def ov (r : Fin 4) : ℤ := ![500,500,500,35] r
def orderSq (m : ℕ) : ℤ := ((m:ℤ)+1)^2

noncomputable section

def tot (F : Family) (r : Fin 4) (m i j : ℕ) :=
  orderSq m * component r (join (F r)) true i j + component r (join (F r)) false i j

def rhs (F : Family) (r : Fin 4) (m i j : ℕ) :=
  (pc r+ov r)*tot F (g1 r) m i j - ov r*tot F (g2 r) m i j

def both (F : Family) (r : Fin 4) (m i : ℕ) :=
  orderSq m*row (point r) (source r) i (join (F r) i) true +
    row (point r) (source r) i (join (F r) i) false

def rhsRow (F : Family) (r : Fin 4) (m i : ℕ) :=
  (pc r+ov r)*both F (g1 r) m i - ov r*both F (g2 r) m i

def denominator (m : ℕ) : ℝ := 10^133*((m:ℝ)+1)^2
def rescale (m : ℕ) (q : ℤ) : ℝ := (q:ℝ)/denominator m

variable {i j : ℕ} {F : Family}

lemma both_eq (F : Family) (r : Fin 4) (m : ℕ) (h : i ≤ 2160) :
    both F r m i = zword 768 (width i+1) (tot F r m i) := by
  rw [both,row_eq h (point_bound r),row_eq h (point_bound r),zsmul,zadd]
  rfl

theorem rhsRow_eq (F : Family) (r : Fin 4) (m : ℕ) (h : i ≤ 2160) :
    rhsRow F r m i = zword 768 (width i+1) (rhs F r m i) := by
  rw [rhsRow,both_eq _ _ _ h,both_eq _ _ _ h,zsmul,zsmul,zsub]
  rfl

lemma weights (r : Fin 4) : (pc r:ℝ) = (poleC r:ℝ)*10^5 ∧
    (ov r:ℝ) = (outerV r:ℝ)*10^5 ∧ |(poleC r:ℝ)+(outerV r:ℝ)| ≤ 1/50 ∧
    |(outerV r:ℝ)| ≤ 1/50 := by
  fin_cases r <;> norm_num [pc,ov,poleC,outerV,Matrix.cons_val]

lemma tot_eq (F : Family) (r : Fin 4) (m i j : ℕ) :
    (tot F r m i j:ℝ) = ((m:ℝ)+1)^2*10^128*fromComponents r (join (F r)) m i j := by
  unfold tot orderSq fromComponents decode
  push_cast
  field_simp

lemma rhs_eq (F : Family) (r : Fin 4) (m i j : ℕ) :
    rescale m (rhs F r m i j) =
    ((poleC r:ℝ)+(outerV r:ℝ))*fromComponents (g1 r) (join (F (g1 r))) m i j -
      (outerV r:ℝ)*fromComponents (g2 r) (join (F (g2 r))) m i j := by
  unfold rhs rescale denominator
  push_cast
  rw [tot_eq,tot_eq,(weights r).1,(weights r).2.1]
  field_simp

theorem rhs_precision (p : ∀ r, Pieces r (F r)) (r : Fin 4) (m : ℕ) (h : col i j ≤ 2160) :
    |rescale m (rhs F r m i j) - targetMatrix r m i (col i j)| ≤ 1/10^32 := by
  rw [rhs_eq,targetMatrix,sub_sub_sub_comm,←mul_sub,←mul_sub]
  refine (abs_sub ..).trans ?_
  rw [abs_mul,abs_mul]
  obtain ⟨_,_,a,b⟩ := weights r
  exact (add_le_add (mul_le_mul a ((p (g1 r)).entry m h) (abs_nonneg _) (by norm_num))
    (mul_le_mul b ((p (g2 r)).entry m h) (abs_nonneg _) (by norm_num))).trans (by norm_num)

end
end SphericalDesigns.Construction.Moments
