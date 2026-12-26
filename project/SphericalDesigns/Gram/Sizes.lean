import SphericalDesigns.Gram.Sheets
import SphericalDesigns.VerifiedDot.Clip

/-! Bounds for signed digits before and after merging the weighted
Gram matrix with the integral matrix. No estimates on eigenvalues
enter the size argument. -/
namespace SphericalDesigns.Construction.Gram
open SphericalDesigns.VerifiedDot Finset Moments Low Transition
noncomputable section
set_option maxHeartbeats 1800000
set_option exponentiation.threshold 1600
set_option maxRecDepth 24576

variable {i j k d m l : ℕ}

lemma sq_small (hm : m < 309) : |orderSq m| ≤ 100000 := by
  rw [orderSq,sq]
  have h : |(m:ℤ)+1| ≤ 309 := by rw [abs_le];omega
  exact (times h h).trans (by norm_num)

lemma component_bound (r : Fin 4) (v : Lines) (e : Bool) (h : col i j ≤ 2160) :
    |component r v e i j| ≤ 2^525 := by
  have a (x : ℤ) (b : |x| < 2^750) : |x / 2^560| ≤ 2^190 := by
    rw [abs_lt] at b
    rw [abs_le]
    norm_num at b ⊢
    omega
  exact (times (by norm_num [multiplier] : |multiplier| ≤ 2^325)
    (a _ (rawTerm_bound (point_bound r) h (source r) (v i) e))).trans (by norm_num)

lemma rhs_bound (F : Family) (r : Fin 4) (hm : m < 309) (h : col i j ≤ 2160) :
    |rhs F r m i j| ≤ 2^560 := by
  have a (z : Fin 4) : |tot F z m i j| ≤ 2^545 :=
    (addb (times (sq_small hm) (component_bound z (join (F z)) true h))
      (component_bound z (join (F z)) false h)).trans (by norm_num)
  have b : |pc r+ov r| ≤ 2000 ∧ |ov r| ≤ 500 := by
    fin_cases r <;> norm_num [pc,ov,Matrix.cons_val]
  exact (subb (times b.1 (a (g1 r))) (times b.2 (a (g2 r)))).trans (by norm_num)

lemma Spec.w_small (S : Spec) (hd : d < 304) (e : Bool) (p : ℕ) : |S.w d e p| ≤ 2^164 := by
  have h := S.w_error d e p
  have u := S.cost_bound hd e p
  apply (Int.cast_le (R:=ℝ)).mp
  push_cast
  rw [abs_le] at h u ⊢
  constructor <;> linarith only [h.1,h.2,u.1,u.2]

lemma Spec.dir_small (S : Spec) (F : Data) (e : Bool) (i k : ℕ) :
    |S.zdir F e i k| ≤ 2^560 := by
  have a (d) (hd : d < 304) : |S.zgroup F d e i k| ≤ 2^550 := by
    unfold zgroup
    rw [accum_eq]
    refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (2:ℤ)^544) ?_).trans
      (by norm_num))
    intro p hp
    have u := mem_range.mp hp
    exact (times (times (S.w_small hd e p) (sample_small hd (F d) e u i))
      (sample_small hd (F d) e u k)).trans (by norm_num)
  have v := Arc.max_end S.r
  rw [zdir,accum_eq]
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (2:ℤ)^550)
    (fun d h => a d ((mem_range.mp h).trans_le v))).trans ?_)
  rw [sum_const,card_range,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr v) (by positivity)).trans (by norm_num)

lemma Spec.goal_small (S : Spec) (F : Data) (T : Family)
    (hm : m < 309) (h : col i j ≤ 2160) : |S.goal F T m i j| ≤ 2^600 :=
  (subb (times (by norm_num : |(10:ℤ)^5| ≤ 10^5) (addb
    (times (sq_small hm) (S.dir_small F true i (col i j))) (S.dir_small F false i (col i j))))
      (rhs_bound T S.r hm h)).trans (by norm_num)

def merged (A : Sheet) (T : Family) (r : Fin 4) (m i : ℕ) :=
  10^5 * (orderSq m * A true i + A false i) - rhsRow T r m i

def restricted (A : Sheet) (T : Family) (r : Fin 4) (m i l : ℕ) :=
  clip 768 (width i+1) l 700 (merged A T r m i)

variable {S : Spec} {A : Sheet} {V : Bank} {W : Weights} {F : Data}

theorem Exact.merged (u : Exact V (truncated (endAt S.r) W) A) (v : Checked V F)
    (w : WeightsFit W S) (T : Family) (m : ℕ) (h : i ≤ 2160) :
    Gram.merged A T S.r m i = zword 768 (width i+1) (S.goal F T m i) := by
  rw [Gram.merged,u.zdir v w true h,u.zdir v w false h,rhsRow_eq _ _ _ h,zsmul,zadd,zsmul,zsub]
  rfl

theorem Exact.restricted (u : Exact V (truncated (endAt S.r) W) A) (v : Checked V F)
    (w : WeightsFit W S) (T : Family) (hm : m < 309) (h : i ≤ 2160) (cut : l ≤ width i+1) :
    Gram.restricted A T S.r m i l = zword 768 l (S.goal F T m i) := by
  rw [Gram.restricted,u.merged v w T m h]
  exact clip_eq (by decide) cut fun _ a =>
    (S.goal_small F T hm ((inside_row h).mp a)).trans_lt (by norm_num)

end
end SphericalDesigns.Construction.Gram
