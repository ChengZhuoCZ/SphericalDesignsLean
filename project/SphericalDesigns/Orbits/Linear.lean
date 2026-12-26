import SphericalDesigns.Orbits.Jacobian

/-! Entrywise error of the scaled matrix product. For each representative
two rounding errors are each bounded by B. No order of cancellation is
assumed. -/
namespace SphericalDesigns.Orbits.Cfg
open Finset VerifiedDot
set_option maxHeartbeats 1200000
variable {c : Cfg}

lemma Params.scale_eq (p : c.Params) (r k : ℕ) (j : Fin c.d) :
    (c.J:ℝ)*c.H*(c.T*product c.b c.sym c.kinds c.centers c.Z c.V r k j) =
      ∑ i : Fin c.n, ((c.factor k i:ℝ) * slopeZ c.b r k (c.centers i) * c.cz i j +
        (c.factor k i:ℝ) * slopeV c.b r k (c.centers i) * c.cv i j) := by
  have t := p.tp
  have h := p.hp
  unfold product
  simp only [mul_sum]
  apply sum_congr rfl
  intro i _
  dsimp only [factor,Z,V,kinds,weights]
  push_cast
  field_simp

lemma Params.pair_error (p : c.Params) (r k : ℕ) (j : Fin c.d)
    (hs : checkAll (c.checkSlope r k) c.n = true) :
    |(c.J:ℝ)*c.H*(c.T*product c.b c.sym c.kinds c.centers c.Z c.V r k j) -
      (c.pairDot r k j:ℝ)| ≤ 2*c.n*(c.B:ℝ) := by
  have estimate (a : ℝ) (b z : ℤ) (h : |a-b| ≤ 1) (l : |z| ≤ (c.B:ℤ)) :
      |a*z-(b:ℝ)*z| ≤ c.B := by
    rw [← sub_mul,abs_mul]
    calc
      _ ≤ 1*(c.B:ℝ) := mul_le_mul h (by exact_mod_cast l) (abs_nonneg _) zero_le_one
      _ = _ := one_mul _
  rw [p.scale_eq,p.pair_eq r k j hs,Int.cast_sum,← sum_sub_distrib]
  apply le_trans (abs_sum_le_sum_abs ..)
  apply le_trans (b:=∑ _ : Fin c.n, 2*(c.B:ℝ))
  · apply sum_le_sum
    intro i _
    rw [Int.cast_add,Int.cast_mul,Int.cast_mul,add_sub_add_comm]
    apply le_trans (abs_add_le ..)
    rw [two_mul]
    exact add_le_add (estimate _ _ _ (p.jz_error r k i) (signed_le ..))
      (estimate _ _ _ (p.jv_error r k i) (signed_le ..))
  · simp; exact le_of_eq (by ring)

lemma Params.linear (p : c.Params) (r k : ℕ) (i j : Fin c.d)
    (hs : checkAll (c.checkSlope r k) c.n = true)
    (h : c.checkLinear r k i j = true) :
    |idEntry i j - (c.T:ℝ)*product c.b c.sym c.kinds c.centers c.Z c.V r k j| * c.d ≤ 1/4 := by
  let a : ℝ := c.J*(c.H:ℝ)
  let b : ℝ := c.T*product c.b c.sym c.kinds c.centers c.Z c.V r k j
  let m := c.pairDot r k j
  let z := (((if i.val = j.val then c.J*c.H else 0 : ℕ) : ℤ) - m)
  have ap : 0 < a := mul_pos (Nat.cast_pos.mpr p.jp) (Nat.cast_pos.mpr p.hp)
  have l : 4*(c.d:ℝ)*((z.natAbs:ℝ)+2*c.n*(c.B:ℝ)) ≤ a := by
    unfold a
    exact_mod_cast of_decide_eq_true h
  have ez : (z:ℝ) = a*idEntry i j - (m:ℝ) := by
    by_cases e : i=j
    · simp [e,z,a,idEntry]
    · simp [z,idEntry,e,show i.val ≠ j.val from fun eq => e (Fin.ext eq)]
  rw [Int.cast_natAbs,Int.cast_abs,ez] at l
  have err : |a*b - (m:ℝ)| ≤ 2*c.n*(c.B:ℝ) := p.pair_error r k j hs
  have bound : a*|idEntry i j-b| ≤ |a*idEntry i j-(m:ℝ)| + 2*c.n*(c.B:ℝ) := by
    rw [← abs_of_pos ap,← abs_mul,abs_of_pos ap,mul_sub]
    exact (abs_sub_le (a*idEntry i j) (m:ℝ) (a*b)).trans (add_le_add le_rfl
      (by rw [abs_sub_comm]; exact err))
  have key := (mul_le_mul_of_nonneg_left bound (by positivity : (0:ℝ) ≤ 4*c.d)).trans l
  change |idEntry i j-b| * c.d ≤ 1/4
  apply le_of_mul_le_mul_left _ ap
  linarith only [key]

end SphericalDesigns.Orbits.Cfg
