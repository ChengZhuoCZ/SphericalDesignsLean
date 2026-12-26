import SphericalDesigns.Orbits.Correction

/-! Exact scaled integer evaluations of one orbit. The two Chebyshev
recurrences, including their initial conditions, use the same scale.
The latitude derivative uses truncated subtraction in exponents. -/
namespace SphericalDesigns.Orbits
open Finset
set_option maxHeartbeats 1000000

structure Sample where
  z : ℤ
  v : ℤ
  kind : Kind
  deriving Repr

noncomputable def Sample.center (a : Sample) (S : ℕ) : Position :=
  ⟨(a.z:ℝ)/S,(a.v:ℝ)/S⟩

def Sample.q (a : Sample) (S : ℕ) : ℤ := (S:ℤ)^2-a.z^2

def chebNum (S : ℕ) (v : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => v
  | r+2 => 2*v*chebNum S v (r+1) - (S:ℤ)^2*chebNum S v r

def derivNum (S : ℕ) (v : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => S
  | r+2 => 2*(S:ℤ)*chebNum S v (r+1) + 2*v*derivNum S v (r+1) -
    (S:ℤ)^2*derivNum S v r

def den (S b r k : ℕ) := S^k * (S^2)^(b*r) * S^r

def Sample.num (a : Sample) (S b r k : ℕ) : ℤ :=
  a.z^k * a.q S ^(b*r) * chebNum S a.v r

def Sample.numZ (a : Sample) (S b r k : ℕ) : ℤ :=
  ((k:ℤ)*S*a.z^(k-1)*a.q S^(b*r) +
    a.z^k*((↑(b*r:ℕ):ℤ)*a.q S^(b*r-1)*(-2*a.z*S))) * chebNum S a.v r

def Sample.numV (a : Sample) (S b r k : ℕ) : ℤ :=
  a.z^k * a.q S ^(b*r) * derivNum S a.v r

variable {S : ℕ}

lemma chebNum_eval (s : 0 < S) (v : ℤ) (r : ℕ) :
    (chebNum S v r:ℝ) = cheb (v/S) r * (S:ℝ)^r := by
  have h : (S:ℝ) ≠ 0 := by positivity
  induction r using Nat.twoStepInduction with
  | zero => simp [chebNum,cheb]
  | one => simp [chebNum,cheb,h]
  | more r e f =>
    rw [chebNum,cheb]
    push_cast
    rw [e,f]
    simp only [pow_succ]
    field_simp

lemma derivNum_eval (s : 0 < S) (v : ℤ) (r : ℕ) :
    (derivNum S v r:ℝ) = chebD (v/S) r * (S:ℝ)^r := by
  have h : (S:ℝ) ≠ 0 := by positivity
  induction r using Nat.twoStepInduction with
  | zero => simp [derivNum,chebD]
  | one => simp [derivNum,chebD]
  | more r e f =>
    rw [derivNum,chebD]
    push_cast
    rw [e,f,chebNum_eval s]
    simp only [pow_succ]
    field_simp

namespace Sample

lemma z_eval (s : 0 < S) (a : Sample) :
    (a.z:ℝ) = (a.center S).z*S := by simp [center,show (S:ℝ) ≠ 0 by positivity]

lemma q_eval (s : 0 < S) (a : Sample) :
    (a.q S:ℝ) = (1-(a.center S).z^2)*(S:ℝ)^2 := by
  simp only [q,Int.cast_sub,Int.cast_pow,Int.cast_natCast]
  rw [z_eval s]; ring

lemma num_eval (s : 0 < S) (a : Sample) (b r k : ℕ) :
    (a.num S b r k:ℝ) = term b r k (a.center S) * den S b r k := by
  unfold num term den
  push_cast
  rw [chebNum_eval s,q_eval s,z_eval s,show (a.center S).v = (a.v:ℝ)/S from rfl]
  simp only [mul_pow]
  ring

lemma numV_eval (s : 0 < S) (a : Sample) (b r k : ℕ) :
    (a.numV S b r k:ℝ) = slopeV b r k (a.center S) * den S b r k := by
  unfold numV slopeV den
  push_cast
  rw [derivNum_eval s,q_eval s,z_eval s,show (a.center S).v = (a.v:ℝ)/S from rfl]
  simp only [mul_pow]
  ring

lemma numZ_eval (s : 0 < S) (a : Sample) (b r k : ℕ) :
    (a.numZ S b r k:ℝ) = slopeZ b r k (a.center S) * den S b r k := by
  have u (x y : ℝ) (j : ℕ) :
      (j:ℝ)*y*(x*y)^(j-1) = j*x^(j-1)*y^j := by
    cases j
    · simp
    · simp only [Nat.add_sub_cancel,mul_pow,pow_succ]; ring
  have v (x y z : ℝ) (j : ℕ) :
      (j:ℝ)*(x*y^2)^(j-1)*(-2*(z*y)*y) = j*x^(j-1)*(-2*z)*(y^2)^j := by
    cases j
    · simp
    · simp only [Nat.add_sub_cancel,mul_pow,pow_succ]; ring
  unfold numZ slopeZ den
  simp only [Int.cast_mul,Int.cast_add,Int.cast_natCast,Int.cast_pow,Int.cast_neg,Int.cast_ofNat]
  rw [chebNum_eval s,q_eval s,z_eval s,show (a.center S).v = (a.v:ℝ)/S from rfl,u,v]
  simp only [mul_pow,Nat.cast_mul,Nat.cast_pow]
  ring

end Sample
end SphericalDesigns.Orbits
