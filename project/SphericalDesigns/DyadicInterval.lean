import Mathlib.Tactic
import Mathlib.Data.Real.Sqrt

/-! Outward rounding for signed dyadic intervals. An interval is in integer units, and
a positive scale B interprets each endpoint as the rational endpoint/B. -/
namespace SphereCert.Support
structure ZBox where
  lo : ℤ
  hi : ℤ
deriving DecidableEq, Repr

def ZBox.Holds (s : ℤ) (A : ZBox) (x : ℝ) : Prop :=
  (A.lo : ℝ) ≤ s*x ∧ s*x ≤ (A.hi : ℝ)

def ceilDiv (n d : ℤ) := -((-n)/d)

theorem floorMul_le (n : ℤ) {d : ℤ} (hd : 0 < d) : n / d * d ≤ n :=
  Int.ediv_mul_le _ hd.ne'

theorem le_ceilMul (n : ℤ) {d : ℤ} (hd : 0 < d) : n ≤ ceilDiv n d * d := by
  simpa [ceilDiv,neg_mul] using neg_le_neg (floorMul_le (-n) hd)

def divPos (a : ZBox) (d : ℤ) : ZBox := ⟨a.lo / d, ceilDiv a.hi d⟩

theorem divPos_sound {s d : ℤ} {a : ZBox} {x : ℝ} (hd : 0<d) (h : a.Holds s x) :
    (divPos a d).Holds s (x / d) := by
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have hl : (↑(a.lo / d) : ℝ) * d ≤ a.lo := by exact_mod_cast floorMul_le a.lo hd
  have hu : (a.hi : ℝ) ≤ (ceilDiv a.hi d:ℤ) * (d:ℝ) := by exact_mod_cast le_ceilMul a.hi hd
  change (↑(a.lo/d):ℝ) ≤ (s:ℝ)*(x/d) ∧ (s:ℝ)*(x/d) ≤ ↑(ceilDiv a.hi d)
  rw [←mul_div_assoc];exact ⟨(le_div_iff₀ hd').2 (hl.trans h.1), (div_le_iff₀ hd').2 (h.2.trans hu)⟩

/-- A corner test proves a bilinear range without assumptions on the signs of the endpoints. -/
theorem product_corner_lower {a b c d x y z : ℝ} (hx : a ≤ x ∧ x ≤ b)
    (hy : c ≤ y ∧ y ≤ d) (h : z≤a*c ∧ z≤a*d ∧ z≤b*c ∧ z≤b*d) : z≤x*y := by
  rcases le_total 0 y with yp|yn
  · apply le_trans _ (mul_le_mul_of_nonneg_right hx.1 yp)
    rcases le_total 0 a with ap|an
    · exact h.1.trans (mul_le_mul_of_nonneg_left hy.1 ap)
    · exact h.2.1.trans (mul_le_mul_of_nonpos_left hy.2 an)
  · apply le_trans _ (mul_le_mul_of_nonpos_right hx.2 yn)
    rcases le_total 0 b with bp|bn
    · exact h.2.2.1.trans (mul_le_mul_of_nonneg_left hy.1 bp)
    · exact h.2.2.2.trans (mul_le_mul_of_nonpos_left hy.2 bn)

theorem product_corner_upper {a b c d x y z : ℝ} (hx : a ≤ x ∧ x ≤ b)
    (hy : c ≤ y ∧ y ≤ d) (h : a*c≤z ∧ a*d≤z ∧ b*c≤z ∧ b*d≤z) : x*y≤z := by
  rcases le_total 0 y with yp|yn
  · apply le_trans (mul_le_mul_of_nonneg_right hx.2 yp)
    rcases le_total 0 b with bp|bn
    · exact (mul_le_mul_of_nonneg_left hy.2 bp).trans h.2.2.2
    · exact (mul_le_mul_of_nonpos_left hy.1 bn).trans h.2.2.1
  · apply le_trans (mul_le_mul_of_nonpos_right hx.1 yn)
    rcases le_total 0 a with ap|an
    · exact (mul_le_mul_of_nonneg_left hy.2 ap).trans h.2.1
    · exact (mul_le_mul_of_nonpos_left hy.1 an).trans h.1

def min4 (a b c d : ℤ) := min (min a b) (min c d)
def max4 (a b c d : ℤ) := max (max a b) (max c d)
def mulOut (s : ℤ) (a b : ZBox) : ZBox :=
  ⟨min4 (a.lo*b.lo) (a.lo*b.hi) (a.hi*b.lo) (a.hi*b.hi) / s,
    ceilDiv (max4 (a.lo*b.lo) (a.lo*b.hi) (a.hi*b.lo) (a.hi*b.hi)) s⟩

theorem mulOut_sound {s : ℤ} (hs : 0<s) {a b : ZBox} {x y : ℝ}
    (ha : a.Holds s x) (hb : b.Holds s y) : (mulOut s a b).Holds s (x*y) := by
  let A:=a.lo*b.lo; let B:=a.lo*b.hi; let C:=a.hi*b.lo; let D:=a.hi*b.hi
  let low:=min4 A B C D; let high:=max4 A B C D
  have lhs : (low:ℝ)≤(s:ℝ)*x*((s:ℝ)*y) := by
    apply product_corner_lower ha hb
    dsimp [low,min4,A,B,C,D];push_cast;constructor
    · exact (min_le_left _ _).trans (min_le_left _ _)
    constructor
    · exact (min_le_left _ _).trans (min_le_right _ _)
    constructor
    · exact (min_le_right _ _).trans (min_le_left _ _)
    · exact (min_le_right _ _).trans (min_le_right _ _)
  have rhs : (s:ℝ)*x*((s:ℝ)*y)≤(high:ℝ) := by
    apply product_corner_upper ha hb
    dsimp [high,max4,A,B,C,D];push_cast;constructor
    · exact (le_max_left _ _).trans (le_max_left _ _)
    constructor
    · exact (le_max_right _ _).trans (le_max_left _ _)
    constructor
    · exact (le_max_left _ _).trans (le_max_right _ _)
    · exact (le_max_right _ _).trans (le_max_right _ _)
  have hl : ((low/s:ℤ):ℝ) * s ≤ low := by exact_mod_cast floorMul_le low hs
  have hu : (high:ℝ) ≤ (ceilDiv high s:ℤ) * (s:ℝ) := by exact_mod_cast le_ceilMul high hs
  have hp : (0:ℝ)<s := by exact_mod_cast hs
  change (↑(low/s):ℝ)≤s*(x*y) ∧ s*(x*y)≤↑(ceilDiv high s)
  rw [show (s:ℝ)*x*((s:ℝ)*y)=(s*(x*y))*s by ring] at lhs rhs
  exact ⟨(mul_le_mul_iff_left₀ hp).mp (hl.trans lhs),(mul_le_mul_iff_left₀ hp).mp (rhs.trans hu)⟩

/-- Verify a rational square-root enclosure by integer inequalities only, including exact squares. -/
theorem sqrtRange {p q S l u : ℕ} (hq : 0 < q)
    (lh : l^2*q ≤ S^2*p) (uh : S^2*p ≤ u^2*q) :
    (l:ℝ) ≤ (S:ℝ)*Real.sqrt ((p:ℝ)/q) ∧ (S:ℝ)*Real.sqrt ((p:ℝ)/q) ≤ u := by
  have hq' : (0:ℝ)<q := by exact_mod_cast hq
  have h1 : (l:ℝ)^2*q ≤ (S:ℝ)^2*p := by exact_mod_cast lh
  have h2 : (S:ℝ)^2*p ≤ (u:ℝ)^2*q := by exact_mod_cast uh
  have sq : ((S:ℝ)*Real.sqrt ((p:ℝ)/q))^2 = ((S:ℝ)^2*p)/q := by
    rw [mul_pow,Real.sq_sqrt (by positivity),mul_div_assoc]
  have l2 : (l:ℝ)^2 ≤ ((S:ℝ)*Real.sqrt ((p:ℝ)/q))^2 := by rw[sq]; exact (le_div_iff₀ hq').2 h1
  have u2 : ((S:ℝ)*Real.sqrt ((p:ℝ)/q))^2 ≤ (u:ℝ)^2 := by rw[sq]; exact (div_le_iff₀ hq').2 h2
  exact ⟨(sq_le_sq₀ (by positivity) (by positivity)).mp l2,(sq_le_sq₀ (by positivity) (by positivity)).mp u2⟩

end SphereCert.Support

#print axioms SphereCert.Support.mulOut_sound
#print axioms SphereCert.Support.divPos_sound
#print axioms SphereCert.Support.sqrtRange
