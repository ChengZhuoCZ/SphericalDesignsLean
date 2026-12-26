import SphericalDesigns.Triangle.Row

/-! Relate the integer residual to the actual real symmetric matrix,
including the sign and scaling of the integral contribution. -/
namespace SphericalDesigns.Construction.Triangle
open Finset Moments Gram Bessel Arc Low
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 24576
set_option exponentiation.threshold 1800

def K (L : Columns) (s i q : ℕ) : ℝ := (entry L ((i-s)/2) q:ℝ)/10^24

def err (S : Spec) (L : Columns) (s m : ℕ) : Bessel.Matrix :=
  difference (S.form m) (range L.length) (K L s) (allowance S.r)

variable {i j s u v m l n : ℕ} {r : Fin 4}
  {A : Sheet} {T : Family} {L : Columns} {S : Spec} {V : Bank} {F : Data} {W : Weights}

lemma integral_symm (m : ℕ) (T : ℝ) (i k : ℕ) :
    Bessel.entry m T i k = Bessel.entry m T k i := by
  simp only [Bessel.entry,U]
  rw [I_symm 1 i k, I_symm 3 i k]
  ring

lemma form_symm (S : Spec) (m i k : ℕ) : S.form m i k = S.form m k i := by
  have d (e) : S.direction e i k = S.direction e k i := by
    unfold Spec.direction Spec.group Spec.piece
    exact sum_congr rfl fun b _ => sum_congr rfl fun p _ => by rw [mul_comm (Gram.column b e p i)]
  simp only [Spec.form_eq,targetMatrix,d,integral_symm m _ i k]

lemma err_symm (S : Spec) (L : Columns) (s m i k : ℕ) :
    err S L s m i k = err S L s m k i := by
  have g : gram (range L.length) (K L s) i k = gram (range L.length) (K L s) k i :=
    sum_congr rfl fun _ _ => mul_comm ..
  have h : diag (allowance S.r) i k = diag (allowance S.r) k i := if_congr eq_comm rfl rfl
  unfold err difference
  rw [h,g,form_symm S m i k]

lemma gram_eq_prod (L : Columns) (s u j : ℕ) :
    gram (range L.length) (K L s) (col s u) (col (col s u) j) = (prod L u (u+j):ℝ)/10^48 := by
  simp only [gram,K,prod,Int.cast_sum,Int.cast_mul,sum_div]
  refine sum_congr rfl fun q _ => ?_
  rw [show (col s u - s)/2 = u by unfold col;omega,
    show (col (col s u) j - s)/2 = u+j by unfold col;omega]
  ring

lemma diagonal_real (r : Fin 4) (m i j : ℕ) :
    rescale m (diagonal r m j) = diag (allowance r) i (col i j) := by
  unfold diagonal Arc.diag
  simp only [show i = col i j ↔ j = 0 by unfold col;omega]
  split
  · unfold rescale denominator allowance credit orderSq
    split <;> push_cast <;> field_simp <;> ring
  · simp [rescale]

lemma prod_real (L : Columns) (m s u j : ℕ) :
    rescale m (scale m*prod L u (u+j)) =
      gram (range L.length) (K L s) (col s u) (col (col s u) j) := by
  rw [gram_eq_prod,rescale,denominator,scale,orderSq]
  push_cast
  field_simp
  ring

lemma residual_precision (t : ∀ r, Pieces r (T r)) (v : Valid F)
    (S : Spec) (L : Columns) (m : ℕ) (h : col (col s u) j ≤ degree S.r) :
    |rescale m (residual S F T L m s u j) - err S L s m (col s u) (col (col s u) j)| ≤
      5/10^16 := by
  have a := S.precision t v m (h.trans (degree_bound S.r))
  rw [residual,show ∀ x y z, rescale m (x+y-z) = rescale m x + rescale m y - rescale m z from
      fun x y z => by simp [rescale,add_div,sub_div],
    diagonal_real S.r m (col s u),prod_real L m s,err,difference,
    sub_sub_sub_cancel_right,add_sub_add_right_eq_sub]
  exact a

lemma residual_limit {x : ℤ} (m : ℕ) (h : |x| ≤ 2^400) : |rescale m x| ≤ 27/10^14 := by
  have b := (Int.cast_le (R:=ℝ)).mpr h
  push_cast at b
  have z : (10:ℝ)^133 ≤ denominator m := by
    simpa [denominator] using mul_le_mul_of_nonneg_left
      (one_le_pow₀ (le_add_of_nonneg_left (Nat.cast_nonneg (α:=ℝ) m)) (n:=2))
      (show (0:ℝ) ≤ 10^133 by positivity)
  rw [rescale,abs_div,abs_of_nonneg (show 0 ≤ denominator m from by unfold denominator;positivity)]
  rw [div_le_iff₀ (show 0 < denominator m by unfold denominator;positivity)]
  linarith only [b,z]

theorem entry_bound (u0 : Exact V (truncated (endAt S.r) W) A) (v0 : Checked V F)
    (w : WeightsFit W S) (t : ∀ r, Pieces r (T r)) (f : Valid F)
    (b : L.length ≤ 1200) (hm : m < 309)
    (a : col (col s u) j ≤ degree S.r) (ok : test A T S.r L m s u = true) :
    |err S L s m (col s u) (col (col s u) j)| ≤ 3/10^13 := by
  have d := residual_limit m (test_spec u0 v0 w b hm
    (by unfold col at a ⊢;omega) ok a)
  have p := residual_precision t f S L m a
  rw [abs_sub_comm] at p
  have tr (x y : ℝ) : |x| ≤ |x-y|+|y| := by
    simpa only [sub_add_cancel] using abs_add_le (x-y) y
  exact (tr ..).trans ((add_le_add p d).trans (by norm_num))

end
end SphericalDesigns.Construction.Triangle
