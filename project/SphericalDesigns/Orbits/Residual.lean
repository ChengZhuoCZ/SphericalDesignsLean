import SphericalDesigns.Orbits.Data

/-! Integer checks for the value and the second-order remainder of
each moment equation on the correction box. -/
namespace SphericalDesigns.Orbits.Cfg
open Finset
set_option maxHeartbeats 1100000

variable (c : Cfg)

def target (r k : ℕ) := if r = 0 ∧ k % 2 = 0 then (c.t+1)^2 else 0

def residual (r k : ℕ) : ℤ :=
  let D := den c.S c.b r k
  ((k+1:ℕ):ℤ) *
    (intSum (fun i => (c.weights i:ℤ)*(c.X i).num c.S c.b r k) c.n +
      (polarTerm c.sym r * D : ℕ)) -
    (c.target r k * D : ℕ)

def checkBase (r k : ℕ) := decide (4*c.T*(c.residual r k).natAbs ≤ den c.S c.b r k)
def checkQuad (r k : ℕ) := decide (4*c.T*majorant c.t c.b r k ≤ c.U^2)

variable {c}

lemma Params.dpos (p : c.Params) (r k : ℕ) : 0 < den c.S c.b r k := by
  have := p.sp
  unfold den
  positivity

lemma Params.residual_eval (p : c.Params) (r k : ℕ) :
    (c.residual r k:ℝ) =
      equation c.t c.b c.sym c.kinds c.centers r k * den c.S c.b r k := by
  have tar : (c.target r k:ℝ) = if r = 0 ∧ k%2 = 0 then (((c.t+1)^2:ℕ):ℝ) else (0:ℝ) := by
    simp [target,apply_ite Nat.cast]
  simp only [residual, intSum_eq, Int.cast_sub, Int.cast_add, Int.cast_mul,
    Int.cast_natCast,Int.cast_sum, Nat.cast_mul, Nat.cast_add, Nat.cast_one,tar,
    Sample.num_eval p.sp, equation, weights, kinds, centers]
  simp only [← mul_assoc,← sum_mul]
  ring

lemma Params.base (p : c.Params) (r k : ℕ) (h : c.checkBase r k = true) :
    |(c.T:ℝ)*equation c.t c.b c.sym c.kinds c.centers r k| ≤ 1/4 := by
  have e : 4*(c.T:ℝ)*(c.residual r k).natAbs ≤ (den c.S c.b r k:ℝ) := by
    exact_mod_cast of_decide_eq_true h
  have d : (0:ℝ) < den c.S c.b r k := by exact_mod_cast p.dpos r k
  rw [Int.cast_natAbs,Int.cast_abs,p.residual_eval,abs_mul,abs_of_pos d] at e
  rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
  apply le_of_mul_le_mul_right _ d
  linarith only [e]

lemma Params.quad (p : c.Params) (r k : ℕ) (h : c.checkQuad r k = true) :
    c.T*(c.radius^2*majorant c.t c.b r k) ≤ 1/4 := by
  have e : 4*(c.T:ℝ)*majorant c.t c.b r k ≤ (c.U:ℝ)^2 := by
    exact_mod_cast of_decide_eq_true h
  have := p.up
  unfold radius
  field_simp
  linarith only [e]

end SphericalDesigns.Orbits.Cfg
