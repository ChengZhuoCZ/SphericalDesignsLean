import SphericalDesigns.RingAlias
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.Normed.Ring.InfiniteSum
open Finset Complex
open scoped BigOperators
namespace SphericalDesigns.Construction
noncomputable section

lemma int_ring_alias (D:ℕ) (ζ:ℂ) (hζ:IsPrimitiveRoot ζ D) (k:ℤ):
  (∑ j∈range D,(ζ^k)^j) = if (D:ℤ)∣k then (D:ℂ) else 0 :=by
  have p:(ζ^k)^D=1:=by
    calc _=(ζ^k)^(D:ℤ):=by simp
         _=ζ^(k*(D:ℤ)) := (zpow_mul ..).symm
         _=ζ^((D:ℤ)*k):=by rw[mul_comm k]
         _=(ζ^D)^k:=by rw[zpow_mul];simp
         _=1:=by simp[hζ.pow_eq_one]
  split_ifs with h
  · simp [(hζ.zpow_eq_one_iff_dvd _).mpr h]
  · rw[geom_sum_eq (fun e=>h ((hζ.zpow_eq_one_iff_dvd _).mp e)),p];simp

/-- Exact sampling alias formula for arbitrary summable Fourier
representations. f_j are the true sampled values, not exact Fourier
coefficients substituted for their discrete transforms. -/
theorem sampled_coefficients (D:ℕ)(hD:0<D)(ζ:ℂ)(hζ:IsPrimitiveRoot ζ D)
    (c:ℤ→ℂ) (f:ℕ→ℂ) (l:ℤ)
    (hf:∀j∈range D,HasSum (fun k:ℤ=>c k*(ζ^k)^j) (f j)) :
    HasSum (fun k:ℤ=>if (D:ℤ)∣(k-l) then c k else 0)
       ((D:ℂ)⁻¹*∑j∈range D,f j*(ζ^(-l))^j) :=by
  have hζ':ζ≠0:=hζ.ne_zero (by omega)
  have hh:=hasSum_sum (f:=fun (j:ℕ) (k:ℤ)=>c k*(ζ^k)^j*(ζ^(-l))^j)
    (a:=fun j=>f j*(ζ^(-l))^j) (s:=range D) (fun j hj=>(hf j hj).mul_right _)
  have h:=hh.mul_left (D:ℂ)⁻¹
  convert h using 1
  funext k
  have a (j:ℕ):c k*(ζ^k)^j*(ζ^(-l))^j=c k*(ζ^(k-l))^j:=by
    rw[sub_eq_add_neg,zpow_add₀ hζ',mul_pow,mul_assoc]
  simp only [a,←Finset.mul_sum,int_ring_alias D ζ hζ]
  have d:(D:ℂ)≠0:=by exact_mod_cast hD.ne'
  split_ifs <;> field_simp <;> simp

end
end SphericalDesigns.Construction
