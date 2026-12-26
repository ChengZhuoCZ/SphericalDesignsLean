import SphericalDesigns.Orbits.Family

/-! Algebraic first-order enclosures. Each bound accounts for the
constant, the linear coefficient and the normalized quadratic remainder.
Multiplication is submultiplicative for a step at most one. -/
namespace SphericalDesigns.Orbits
open Real
noncomputable section
set_option maxHeartbeats 1200000

def Model (ε M c a y : ℝ) : Prop :=
  ∃ v r : ℝ, a = ε*v ∧ y = c + a + ε^2*r ∧ |c| + |v| + |r| ≤ M

namespace Model
variable {ε A B c d x y a b : ℝ}

lemma mono (f : Model ε A c a x) (h : A ≤ B) : Model ε B c a x := by
  obtain ⟨v,r,l,e,m⟩ := f
  exact ⟨v,r,l,e,m.trans h⟩

lemma constant (ε c : ℝ) : Model ε |c| c 0 c :=
  ⟨0,0,by ring,by ring,by simp⟩

lemma input (ep : 0 < ε) (hc : |c| ≤ 1) (h : |a| ≤ ε) : Model ε 2 c a (c+a) := by
  have h1 : |a/ε| ≤ 1 := by rw [abs_div,abs_of_pos ep]; exact (div_le_one ep).mpr h
  exact ⟨a/ε,0,(mul_div_cancel₀ a ep.ne').symm,by ring,by rw [abs_zero]; linarith⟩

lemma sub (f : Model ε A c a x) (g : Model ε B d b y) : Model ε (A+B) (c-d) (a-b) (x-y) := by
  obtain ⟨v,r,l,e,m⟩ := f
  obtain ⟨u,s,k,h,n⟩ := g
  exact ⟨v-u,r-s,by rw [l,k]; ring,by rw [e,h]; ring,by
    linarith only [m,n,abs_sub c d,abs_sub v u,abs_sub r s]⟩

lemma mul (f : Model ε A c a x) (g : Model ε B d b y) (lo : 0 ≤ ε) (hi : ε ≤ 1) :
    Model ε (A*B) (c*d) (a*d+c*b) (x*y) := by
  obtain ⟨v,r,l,e,m⟩ := f
  obtain ⟨u,s,k,h,n⟩ := g
  refine ⟨v*d+c*u, r*d+v*u+c*s+ε*(r*u+v*s)+ε^2*(r*s),?_,?_,?_⟩
  · rw [l,k]; ring
  · rw [e,h,l,k]; ring
  have drop (t : ℝ) : |ε*t| ≤ |t| := by
    rw [abs_mul,abs_of_nonneg lo]
    exact mul_le_of_le_one_left (abs_nonneg _) hi
  have drop2 : |ε^2*(r*s)| ≤ |r*s| := by rw [sq,mul_assoc]; exact (drop _).trans (drop _)
  refine le_trans ?_ (mul_le_mul m n (by positivity) ((show 0 ≤ |c|+|v|+|r| by positivity).trans m))
  have h1 := abs_add_le (v*d) (c*u)
  have h2 := abs_add_le (r*d) (v*u)
  have h3 := abs_add_le (r*d+v*u) (c*s)
  have h4 := (abs_add_le (r*d+v*u+c*s) (ε*(r*u+v*s))).trans
    (add_le_add le_rfl ((drop _).trans (abs_add_le ..)))
  have h5 := (abs_add_le (r*d+v*u+c*s+ε*(r*u+v*s)) (ε^2*(r*s))).trans (add_le_add le_rfl drop2)
  rw [abs_mul]
  simp only [abs_mul] at h1 h2 h3 h4 h5 ⊢
  linarith only [h1,h2,h3,h4,h5]

lemma bound (f : Model ε A c a x) : |x-c-a| ≤ ε^2*A := by
  obtain ⟨v,r,_,e,m⟩ := f
  rw [show x-c-a = ε^2*r by linarith only [e],abs_mul,abs_of_nonneg (sq_nonneg _)]
  exact mul_le_mul_of_nonneg_left (by linarith only [m,abs_nonneg c,abs_nonneg v]) (sq_nonneg _)

lemma pow (f : Model ε A c a x) (lo : 0 ≤ ε) (hi : ε ≤ 1) (n : ℕ) :
    Model ε (A^n) (c^n) (n*c^(n-1)*a) (x^n) := by
  induction n with
  | zero => simpa using constant ε 1
  | succ n ih =>
    rw [pow_succ,pow_succ,pow_succ x]
    have z : (↑(n+1:ℕ):ℝ)*c^(n+1-1)*a = (n*c^(n-1)*a)*c+c^n*a := by
      cases n with
      | zero => simp
      | succ n => simp only [Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,pow_succ]; ring
    rw [z]
    exact ih.mul f lo hi

end Model

def chebD (v : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | r+2 => 2*cheb v (r+1) + 2*v*chebD v (r+1) - chebD v r

lemma model_cheb {ε v a : ℝ} (lo : 0 < ε) (hi : ε ≤ 1) (hv : |v| ≤ 1) (da : |a| ≤ ε) (r : ℕ) :
    Model ε (5^r) (cheb v r) (chebD v r * a) (cheb (v+a) r) := by
  have f := Model.input lo hv da
  induction r using Nat.twoStepInduction with
  | zero => simpa [cheb,chebD] using Model.constant ε 1
  | one => simpa [cheb,chebD] using f.mono (by norm_num : (2:ℝ) ≤ 5)
  | more r h0 h1 =>
    have z := ((Model.constant ε 2).mul f lo.le hi).mul h1 lo.le hi
    have hz := z.sub h0
    rw [cheb,chebD,cheb]
    convert hz.mono (B:=5^(r+2)) (by
      simp only [abs_of_pos (by norm_num : (0:ℝ)<2),pow_succ]
      linarith only [show (0:ℝ) ≤ 5^r by positivity]) using 1
    ring

def slopeZ (b r k : ℕ) (x : Position) : ℝ :=
  (k*x.z^(k-1)*(1-x.z^2)^(b*r) +
    x.z^k*((b*r:ℕ)*(1-x.z^2)^(b*r-1)*(-2*x.z))) * cheb x.v r

def slopeV (b r k : ℕ) (x : Position) : ℝ :=
  x.z^k*(1-x.z^2)^(b*r)*chebD x.v r

def shift (x : Position) (a v : ℝ) : Position := ⟨x.z+a,x.v+v⟩

theorem term_bound {ε a v : ℝ} {x : Position} (lo : 0 < ε) (hi : ε ≤ 1)
    (hz : |x.z| ≤ 1) (hv : |x.v| ≤ 1) (da : |a| ≤ ε) (dv : |v| ≤ ε) (b r k : ℕ) :
    |term b r k (shift x a v) - term b r k x - (slopeZ b r k x*a+slopeV b r k x*v)| ≤
      ε^2 * (2^k*5^(b*r)*5^r) := by
  have z := Model.input lo hz da
  have zz : Model ε 5 (1-x.z^2) (-2*x.z*a) (1-(x.z+a)^2) := by
    convert (Model.constant ε 1).sub (z.pow lo.le hi 2) using 1 <;> norm_num
  have f := ((z.pow lo.le hi k).mul (zz.pow lo.le hi (b*r)) lo.le hi).mul
    (model_cheb lo hi hv dv r) lo.le hi
  apply le_trans _ f.bound
  apply le_of_eq
  apply congrArg abs
  dsimp [shift,slopeZ,slopeV,term]
  ring

end
end SphericalDesigns.Orbits
