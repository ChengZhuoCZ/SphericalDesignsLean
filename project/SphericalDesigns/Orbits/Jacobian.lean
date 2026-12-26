import SphericalDesigns.Orbits.Residual

/-! Jacobian scaled by J, rounded towards minus infinity. The error
estimate holds for negative entries as well as positive ones. -/
namespace SphericalDesigns.Orbits
open Finset VerifiedDot
set_option maxHeartbeats 850000

lemma int_div_error {u : ℤ} {D : ℕ} {y : ℝ}
    (hd : 0 < D) (e : (u:ℝ) = y*D) : |y - (↑(u / (D:ℤ)) : ℝ)| ≤ 1 := by
  have dp : (0:ℤ) < D := by exact_mod_cast hd
  have dr : (0:ℝ) < D := by exact_mod_cast hd
  have lo : (0:ℝ) ≤ ((u % D:ℤ):ℝ) := by exact_mod_cast Int.emod_nonneg u dp.ne'
  have hi : ((u % D:ℤ):ℝ) < D := by exact_mod_cast Int.emod_lt_of_pos u dp
  have id := congrArg (Int.cast (R:=ℝ)) (Int.emod_add_mul_ediv u D)
  rw [Int.cast_add,Int.cast_mul,Int.cast_natCast,e] at id
  apply le_of_mul_le_mul_right _ dr
  rw [← abs_of_pos dr,← abs_mul,abs_of_pos dr]
  rw [abs_le]
  constructor <;> linarith only [lo,hi,id]

namespace Cfg
variable (c : Cfg)

def factor (k i : ℕ) := c.J * (k+1) * c.weights i

def jz (r k i : ℕ) : ℤ :=
  (c.factor k i : ℤ) * (c.X i).numZ c.S c.b r k / (den c.S c.b r k:ℤ)

def jv (r k i : ℕ) : ℤ :=
  (c.factor k i : ℤ) * (c.X i).numV c.S c.b r k / (den c.S c.b r k:ℤ)

def checkSlope (r k i : ℕ) :=
  decide ((c.jz r k i).natAbs ≤ c.A) && decide ((c.jv r k i).natAbs ≤ c.A)

def dz (r k i : ℕ) := (c.jz r k i + c.A).toNat
def dv (r k i : ℕ) := (c.jv r k i + c.A).toNat
def rowZ (r k : ℕ) := revWord (2^c.K) (c.dz r k) c.n
def rowV (r k : ℕ) := revWord (2^c.K) (c.dv r k) c.n
def colZ (j : ℕ) := column c.K c.B c.activeZ c.n (c.C j)
def colV (j : ℕ) := column c.K c.B c.activeV c.n (c.rawV j)
def pairDot (r k j : ℕ) :=
  packedDot c.K c.A c.B c.n (c.rowZ r k) (c.colZ j) +
  packedDot c.K c.A c.B c.n (c.rowV r k) (c.colV j)

def checkLinear (r k i j : ℕ) :=
  decide (4*c.d*((((if i = j then c.J*c.H else 0 : ℕ) : ℤ) -
    c.pairDot r k j).natAbs + 2*c.n*c.B) ≤ c.J*c.H)

variable {c}

lemma Params.jz_error (p : c.Params) (r k i : ℕ) :
    |(c.factor k i:ℝ) * slopeZ c.b r k ((c.X i).center c.S) - (c.jz r k i:ℝ)| ≤ 1 := by
  apply int_div_error (p.dpos r k)
  rw [Int.cast_mul,Int.cast_natCast,Sample.numZ_eval p.sp,mul_assoc]

lemma Params.jv_error (p : c.Params) (r k i : ℕ) :
    |(c.factor k i:ℝ) * slopeV c.b r k ((c.X i).center c.S) - (c.jv r k i:ℝ)| ≤ 1 := by
  apply int_div_error (p.dpos r k)
  rw [Int.cast_mul,Int.cast_natCast,Sample.numV_eval p.sp,mul_assoc]

lemma Params.pair_eq (p : c.Params) (r k j : ℕ)
    (h : checkAll (c.checkSlope r k) c.n = true) :
    c.pairDot r k j =
      ∑ i : Fin c.n, (c.jz r k i * c.cz i j + c.jv r k i * c.cv i j) := by
  have z (i) (hi : i < c.n) :
      c.dz r k i ≤ 2*c.A ∧ (c.dz r k i:ℤ)-c.A = c.jz r k i := by
    have e := (checkAll_spec ..).mp h i hi
    simp only [checkSlope,Bool.and_eq_true,decide_eq_true_eq] at e
    unfold dz
    omega
  have v (i) (hi : i < c.n) :
      c.dv r k i ≤ 2*c.A ∧ (c.dv r k i:ℤ)-c.A = c.jv r k i := by
    have e := (checkAll_spec ..).mp h i hi
    simp only [checkSlope,Bool.and_eq_true,decide_eq_true_eq] at e
    unfold dv
    omega
  unfold pairDot rowZ rowV colZ colV
  rw [column_exact p.fits (fun i hi => (z i hi).1),column_exact p.fits (fun i hi => (v i hi).1),
    ← sum_add_distrib,← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro i _
  rw [(z i i.isLt).2,(v i i.isLt).2]
  rfl

end Cfg
end SphericalDesigns.Orbits
