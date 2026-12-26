import SphericalDesigns.Arc.Power

/-! Box for a pair of samples at t+δ±s. Their scalar multipliers may each
differ from 1 by η. The divided difference is used only when l>0. -/
namespace SphericalDesigns.Construction.Arc
open Real Finset
noncomputable section
set_option maxHeartbeats 1100000

structure Box where
  t : ℝ
  z : ℝ
  l : ℝ
  u : ℝ

def Box.mid (b : Box) (k : ℕ) (i : Bool) :=
  (power 0 b.l k i + power 0 b.u k i)/2

def Box.spread (b : Box) (k : ℕ) (i : Bool) (η : ℝ) :=
  power b.z b.u k i - b.mid k i + η*(b.z+b.u)^k / scale b.l i

structure Inside (b : Box) (δ s : ℝ) : Prop where
  shift : |δ| ≤ b.z
  nonneg : 0 ≤ b.l
  low : b.l ≤ s
  high : s ≤ b.u

variable {b : Box} {δ s a c η : ℝ} {i : Bool}

lemma pm_le {u v R : ℝ} (i : Bool) (hu : |u| ≤ R) (hv : |v| ≤ R) : |pm i u v| ≤ R := by
  rw [abs_le] at hu hv ⊢
  unfold pm
  split <;> constructor <;> linarith only [hu.1,hu.2,hv.1,hv.2]

lemma pm_sub (i : Bool) (u v x y : ℝ) : pm i u v - pm i x y = pm i (u-x) (v-y) := by
  unfold pm
  split <;> ring

lemma divided_sub (s : ℝ) (i : Bool) (u v x y : ℝ) :
    divided s i u v - divided s i x y = divided s i (u-x) (v-y) := by
  rw [divided,divided,divided,← sub_div,pm_sub]

lemma Inside.sp (h : Inside b δ s) : 0 ≤ s := h.nonneg.trans h.low
lemma Inside.zp (h : Inside b δ s) : 0 ≤ b.z := (abs_nonneg _).trans h.shift
lemma Inside.up (h : Inside b δ s) : 0 ≤ b.u := h.sp.trans h.high
lemma Inside.sum_pos (h : Inside b δ s) : 0 ≤ b.z+b.u := add_nonneg h.zp h.up

lemma Inside.plus (h : Inside b δ s) : |δ+s| ≤ b.z+b.u :=
  (abs_add_le ..).trans (add_le_add h.shift ((abs_of_nonneg h.sp).le.trans h.high))

lemma Inside.minus (h : Inside b δ s) : |δ-s| ≤ b.z+b.u :=
  (abs_sub ..).trans (add_le_add h.shift ((abs_of_nonneg h.sp).le.trans h.high))

lemma Inside.scale_le (h : Inside b δ s) (i : Bool) : scale b.l i ≤ scale s i := by
  cases i
  · exact le_rfl
  · exact h.low

lemma Inside.divided_le (h : Inside b δ s) (p : 0 < scale b.l i)
    {u v R : ℝ} (hu : |u| ≤ R) (hv : |v| ≤ R) : |divided s i u v| ≤ R / scale b.l i := by
  rw [divided,abs_div,abs_of_pos (p.trans_le (h.scale_le i))]
  exact (div_le_div_of_nonneg_right (pm_le i hu hv) (p.trans_le (h.scale_le i)).le).trans
    (div_le_div_of_nonneg_left ((abs_nonneg _).trans hu) p (h.scale_le i))

lemma Inside.midpoint (h : Inside b δ s) (k : ℕ) (i : Bool) :
    |power δ s k i - b.mid k i| ≤ power b.z b.u k i - b.mid k i := by
  have u := abs_le.mp (shifted h.shift h.sp h.high k i)
  have l := power_mono le_rfl le_rfl h.nonneg h.low k i (x:=0)
  have r := power_mono le_rfl le_rfl h.sp h.high k i (x:=0)
  rw [abs_le,Box.mid]
  constructor <;> linarith only [l,r,u.1,u.2]

def effective (δ s a c : ℝ) (i : Bool) (k : ℕ) :=
  divided s i (a*(δ+s)^k) (c*(δ-s)^k)

lemma perturb {d z : ℝ} (k : ℕ) (ha : |a-1| ≤ η) (h : |d| ≤ z) :
    |a*d^k - d^k| ≤ η*z^k := by
  rw [←sub_one_mul,abs_mul,abs_pow]
  exact mul_le_mul ha (pow_le_pow_left₀ (abs_nonneg _) h k)
    (by positivity) ((abs_nonneg _).trans ha)

theorem Inside.effective_le (h : Inside b δ s) (p : 0 < scale b.l i)
    (ha : |a-1| ≤ η) (hc : |c-1| ≤ η) (k : ℕ) :
    |effective δ s a c i k - b.mid k i| ≤ b.spread k i η := by
  have q := h.divided_le p (perturb k ha h.plus) (perturb k hc h.minus)
  rw [←divided_sub,power_eq _ _ _ _ (p.trans_le (h.scale_le i))] at q
  rw [Box.spread,add_comm]
  exact (abs_sub_le _ (power δ s k i) _).trans (add_le_add q (h.midpoint k i))

lemma Inside.spread_pos (h : Inside b δ s) (p : 0 < scale b.l i) (k : ℕ) (he : 0 ≤ η) :
    0 ≤ b.spread k i η := by
  have u : |(1:ℝ)-1| ≤ η := by simpa
  exact (abs_nonneg _).trans (h.effective_le p u u k)

end
end SphericalDesigns.Construction.Arc
