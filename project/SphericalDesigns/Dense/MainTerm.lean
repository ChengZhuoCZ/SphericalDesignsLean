import SphericalDesigns.Dense.Compare

/-! Retain the first nontrivial multiple on every polygon of size <110.
The two hemispheres have the same phase; the two rings at a spot differ
by half a step. -/
namespace SphericalDesigns.Dense
open Finset Real Polar
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def Beam.coef (a : Beam) (m k : ℕ) (v : Fin (k+1) → ℝ) (b : Bool) :=
  a.constAt (if b then Nval m k v else Eval m k v)
def Beam.raw (a : Beam) (m k : ℕ) (v : Fin (k+1) → ℝ) := a.constAt (channel m k v)

def Spot.primary (g : Spot) (m k : ℕ) (v : Fin (k+1) → ℝ) :=
  if m=g.q ∧ g.q < 110 then 2*√2*g.q*(g.a.raw m k v-g.b.raw m k v) else 0
def Spot.award (g : Spot) (m k : ℕ) (v : Fin (k+1) → ℝ) (b : Bool) :=
  packet g.q m b (g.a.coef m k v b) (g.b.coef m k v b)

variable {L d p m k l h : ℕ} {v : Fin (k+1) → ℝ} {x : Vec}

lemma Native.coef_v (y : Native d p m k v x) (a : Beam) :
    dot d x (a.v0 p) = flipSign p * a.coef m k v true := by
  by_cases e : a.x=0
  · simp [dot,Beam.v0,Beam.constAt,Beam.coef,e]
  simpa only [Beam.v0,Beam.constAt,Beam.coef,if_neg e,if_true,waveD,dot] using y.north a.angle

lemma Native.coef_h (y : Native d p m k v x) (a : Beam) :
    (m:ℝ)*dot d x (a.h0 p) = a.coef m k v false := by
  by_cases e : a.x=0
  · simp [dot,Beam.h0,Beam.constAt,Beam.coef,e]
  simpa only [Beam.h0,Beam.constAt,Beam.coef,if_neg e,Bool.false_eq_true,if_false,dot,
    mul_div_assoc,sum_div] using y.south a.angle

lemma Native.raw (y : Native d p m k v x) (u : m≠0) (a : Beam) :
    dot d x (a.f0 p) = a.raw m k v := by
  by_cases e : a.x=0
  · simp [dot,Beam.f0,Beam.raw,Beam.constAt,e]
  simpa only [Beam.f0,Beam.constAt,Beam.raw,if_neg e,expand,dot] using y.value u a.angle

lemma Native.award (y : Native d p m k v x) (g : Spot) (a : l ≤ m) (b : m ≤ h) :
    pay (price g.q h) l h (dot d x (g.north true p)) (dot d x (g.north false p))
        (dot d x (g.east true p)) (dot d x (g.east false p)) ≤
      100*(g.award m k v true+g.award m k v false) := by
  apply (pay_le a b _ _ _ _ _).trans_eq
  unfold Spot.north Spot.east
  simp only [comb,if_true,Bool.false_eq_true,if_false,dot_add,dot_sub,y.coef_v]
  exact budget_eq m _ p _ _ _ _ _ _
    (by rw [mul_add,y.coef_h,y.coef_h]) (by rw [mul_sub,y.coef_h,y.coef_h])

lemma Native.first (y : Native d p m k v x) {g : Spot} (u : Placed L g)
    (a : l ≤ m) (b : m ≤ h) (o : l%2=m%2) :
    weighted (charge L l h g.nominal) (dot d x (g.first p)) ≤
      -100*(L:ℝ)^2*g.w*(g.primary m k v)^2 := by
  by_cases r : m=g.q ∧ g.q < 110
  · have mp : m≠0 := by have := u.size;omega
    have t : l ≤ g.q ∧ g.q ≤ h ∧ (g.q-l)%2=0 ∧ g.q < 110 := by omega
    unfold Spot.first
    simp only [weighted,charge,Spot.nominal,if_pos t,if_pos r.2,dot_sub,
      y.raw mp,Spot.primary,if_pos r]
    push_cast
    simp only [mul_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    exact le_of_eq (by ring)
  rw [Spot.primary,if_neg r,zero_pow (by decide : 2≠0),mul_zero,weighted]
  apply mul_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
  simp only [charge,Spot.nominal]
  split
  · push_cast;rw [neg_mul,neg_mul,neg_mul];exact neg_nonpos.mpr (by positivity)
  · simp

lemma Native.sample (y : Native d p m k v x) {g : Spot} (u : Placed L g)
    (a : l ≤ m) (b : m ≤ h) (o : l%2=m%2) :
    Dense.sample L p d l h x g ≤
      100*(g.award m k v true+g.award m k v false) -
        100*(L:ℝ)^2*g.w*(g.primary m k v)^2 := by
  exact (add_le_add (y.award g a b) (y.first u a b o)).trans_eq (by ring)

end
end SphericalDesigns.Dense
