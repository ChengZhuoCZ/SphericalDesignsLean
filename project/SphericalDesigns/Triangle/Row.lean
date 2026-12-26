import SphericalDesigns.Triangle.Factor

/-! The exact upper-triangular check. Each accepted row bounds the
signed residual of every entry of that row, with the diagonal shift
and all powers of the physical order included. -/
namespace SphericalDesigns.Construction.Triangle
open Finset SphericalDesigns.VerifiedDot Moments Gram Bessel Low
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 24576
set_option exponentiation.threshold 1800

def credit (r : Fin 4) : ℤ := if r.val = 0 then 10^124 else 45*10^125
def allowance (r : Fin 4) : ℝ := if r.val = 0 then 1/10^9 else 45/10^8
def scale (m : ℕ) := 10^85*orderSq m
def diagonal (r : Fin 4) (m j : ℕ) := if j = 0 then credit r * orderSq m else 0
def span (r : Fin 4) (i : ℕ) := (degree r - i)/2+1

def residual (S : Spec) (F : Data) (T : Family) (L : Columns) (m s u j : ℕ) :=
  S.goal F T m (col s u) j + diagonal S.r m j - scale m*prod L u (u+j)

def left (A : Sheet) (T : Family) (r : Fin 4) (m s u : ℕ) :=
  let i := col s u
  restricted A T r m i (span r i) + credit r*orderSq m

def confirm (L : Columns) (m u n : ℕ) (X : ℤ) :=
  small 768 n 400 (X - scale m*scan u n L 0)

def test (A : Sheet) (T : Family) (r : Fin 4) (L : Columns) (m s u : ℕ) :=
  confirm L m u (span r (col s u)) (left A T r m s u)

variable {i j s u v m l n : ℕ} {r : Fin 4}
  {A : Sheet} {T : Family} {L : Columns} {S : Spec} {V : Bank} {F : Data} {W : Weights}

lemma degree_bound (r : Fin 4) : degree r ≤ 2160 := by unfold degree;split <;> decide

lemma col_le (hi : i ≤ degree r) : j < span r i ↔ col i j ≤ degree r := by
  unfold col span;omega

lemma span_width (r : Fin 4) (i : ℕ) : span r i ≤ width i + 1 := by
  have := degree_bound r
  unfold span width;omega

lemma diag_word (r : Fin 4) (m i : ℕ) :
    credit r * orderSq m = zword 768 (span r i) (diagonal r m) := by
  rw [zword,sum_eq_single_of_mem 0 (mem_range.mpr (by unfold span;omega))]
  · simp [diagonal]
  · intro j _ h
    rw [diagonal,if_neg h,zero_mul]

lemma left_eq (u0 : Exact V (truncated (endAt S.r) W) A) (v0 : Checked V F)
    (w : WeightsFit W S) (T : Family) (hm : m < 309) (h : col s u ≤ degree S.r) :
    left A T S.r m s u = zword 768 (span S.r (col s u))
      (fun j => S.goal F T m (col s u) j + diagonal S.r m j) := by
  dsimp only [left]
  rw [u0.restricted v0 w T hm (h.trans (degree_bound S.r)) (span_width S.r _),
    diag_word _ _ (col s u),zadd]

lemma diag_small (r : Fin 4) (hm : m < 309) (j : ℕ) :
    |diagonal r m j| ≤ 2^450 := by
  have a : |credit r| ≤ 2^430 := by unfold credit;split <;> norm_num
  unfold diagonal
  split
  · exact (times a (sq_small hm)).trans (by norm_num)
  · norm_num

lemma residual_size (S : Spec) (F : Data) (T : Family) (b : L.length ≤ 1200)
    (hm : m < 309) (a : col (col s u) j ≤ degree S.r) :
    |residual S F T L m s u j| + 2^400 < 2^768 := by
  have z := S.goal_small F T hm (a.trans (degree_bound S.r))
  have g := prod_bound b u (u+j)
  exact (add_le_add (subb (addb z (diag_small S.r hm j))
    (times (times (by norm_num : |(10:ℤ)^85| ≤ 10^85) (sq_small hm)) g)) le_rfl).trans_lt
    (by norm_num)

theorem test_spec (u0 : Exact V (truncated (endAt S.r) W) A) (v0 : Checked V F)
    (w : WeightsFit W S) (b : L.length ≤ 1200) (hm : m < 309)
    (h : col s u ≤ degree S.r) (ok : test A T S.r L m s u = true)
    (a : col (col s u) j ≤ degree S.r) : |residual S F T L m s u j| ≤ 2^400 := by
  rw [test,confirm,left_eq u0 v0 w T hm h,product_row,zsmul,zsub] at ok
  exact small_spec (K:=768) (b:=400) (n:=span S.r (col s u)) (f:=residual S F T L m s u)
    (by decide) (fun _ z => residual_size S F T b hm ((col_le h).mp z)) ok ((col_le h).mpr a)

def Run (A : Sheet) (T : Family) (r : Fin 4) (L : Columns) (m s l n : ℕ) :=
  ∀ j : Fin n, test A T r L m s (l+j.val) = true

lemma single (x : test A T r L m s l = true) : Run A T r L m s l 1 := by
  intro j
  rwa [show j.val = 0 by omega,add_zero]

lemma append (x : Run A T r L m s l n) (y : Run A T r L m s (l+n) i) :
    Run A T r L m s l (n+i) := by
  intro j
  by_cases h : j.val < n
  · exact x ⟨j,h⟩
  · have q := y ⟨j.val-n,by omega⟩
    dsimp only at q
    rwa [show l+n+(j.val-n)=l+j.val by omega] at q

end
end SphericalDesigns.Construction.Triangle
