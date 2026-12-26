import SphericalDesigns.Interval.EndpointFeature313
import SphericalDesigns.Interval.TangentBoxes
import SphericalDesigns.ExactC313.Coercivity

open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open scoped BigOperators
namespace SphericalDesigns.ExactC313
open Polar

lemma trueNormProduct (n:ℕ) : (∏ j ∈ Finset.range n, ds j)=diagP n := by
  induction n with
  | zero=>simp [diagP]
  | succ n ih =>
    rw [Finset.prod_range_succ,ih,diagP]
    congr 1
    unfold ds stepQ
    push_cast
    ring_nf

lemma trueEast293 {a:ℕ} (ha:0<a) (ht:50*a<157*D) : eastCol 293 0 (θ a)=east293 (θ a) := by
  have hp:=dyadic_angles ha (by decide:0<D) ht
  have h: Real.sin (θ a) ≠ 0 := (Real.sin_pos_of_pos_of_lt_pi hp.1 hp.2.2).ne'
  rw [east_diag 293 (θ a) h,trueNormProduct]
  norm_num [east293]

/-- The actual row of the kernel-checked Gram block; the assumptions on
this one nontrivial cell of real_enclosed_endpoint are now discharged. -/
theorem actualRow328Col0 :
  |1099511627776 * (Real.sqrt (3159/9859600:ℝ)*
    (eastCol 293 0 (θ a₁)+eastCol 293 0 (θ a₂)))-Ar 328 0| ≤ 1 := by
  rw [trueEast293 (by decide:0<a₁) (by decide),trueEast293 (by decide:0<a₂) (by decide)]
  have ha : Ai 328 0 = 163905539144 := by decide
  rw [Ar,ha]
  have h := verifiedRow328Col0
  unfold S at h
  norm_num only [Nat.reducePow,Nat.cast_ofNat,Int.cast_ofNat] at h ⊢
  rw [abs_le];rcases abs_lt.mp h with ⟨hl,hu⟩
  constructor <;> linarith

#print axioms actualRow328Col0
end SphericalDesigns.ExactC313
