import SphericalDesigns.FourierFilter
import Mathlib.Topology.Algebra.InfiniteSum.Real
open scoped BigOperators
namespace SphericalDesigns.Construction
noncomputable section

lemma inverse_power_step {x:ℝ} (hx:0<x):
    1/(x+1)^12≤(1/x^11-1/(x+1)^11)/11:=by
  field_simp
  apply sub_nonneg.mp
  ring_nf
  positivity

/-- Sharp integral-test rational tail bound, proved by telescoping; does
not use any approximate p-series value. -/
theorem partial_p12 (J n:ℕ) (hJ:0<J):
   (∑k∈Finset.range n,1/(((J:ℝ)+k+1)^12)) ≤
     (1/(J:ℝ)^11-1/((J:ℝ)+n)^11)/11:=by
  induction n with
  | zero=>simp
  | succ n ih=>
    rw[Finset.sum_range_succ]
    have h:=inverse_power_step (x:=(J:ℝ)+n) (by exact_mod_cast (show 0<J+n by omega))
    push_cast;rw[←add_assoc (J:ℝ) (n:ℝ) 1];linarith only[ih,h]

theorem one_sided_p12 (J:ℕ) (hJ:0<J) :
    (∑'k:ℕ, 1/(((J:ℝ)+k+1)^12)) ≤ 1/(11*(J:ℝ)^11):=by
  apply Real.tsum_le_of_sum_range_le (fun i=>by positivity)
  intro n
  calc _ ≤ _:=partial_p12 J n hJ
       _ ≤ (1/(J:ℝ)^11-0)/11:=by gcongr;positivity
       _ = _:=by ring

theorem coefficient_tail (c:ℕ→ℂ) (M:ℝ) (J:ℕ) (hJ:0<J) (hM:0≤M)
    (decay:∀k,‖c (J+k+1)‖≤M*(1/(((J:ℝ)+k+1)^12))) :
    (∑'k:ℕ,‖c (J+k+1)‖)≤M/(11*(J:ℝ)^11):=by
  apply Real.tsum_le_of_sum_range_le (fun _=>norm_nonneg _)
  intro n
  calc _ ≤ ∑k∈Finset.range n,M*(1/(((J:ℝ)+k+1)^12)):=Finset.sum_le_sum fun i _=>decay i
       _ = _:= (Finset.mul_sum ..).symm
       _ ≤ M*((1/(J:ℝ)^11-1/((J:ℝ)+n)^11)/11):=mul_le_mul_of_nonneg_left (partial_p12 J n hJ) hM
       _ ≤ M*((1/(J:ℝ)^11-0)/11):=by gcongr;positivity
       _ = _:=by ring
end
end SphericalDesigns.Construction
