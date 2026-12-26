import SphericalDesigns.DiscreteFourier
import Mathlib.Analysis.Fourier.ZMod
open Finset Complex ZMod AddChar
open scoped ComplexConjugate BigOperators
namespace SphericalDesigns.Construction
noncomputable section

/-- Full quadratic form, not a modewise triangle bound: on a ring, sampling
squares is exactly summing squares of its residue classes. -/
lemma ring_orthogonal {D:ℕ} [NeZero D] (r s:ZMod D) :
    (∑j:ZMod D, stdAddChar (r*j)*conj (stdAddChar (s*j)))=if r=s then (D:ℂ) else 0:=by
  simp_rw [←AddChar.map_neg_eq_conj,←map_add_eq_mul,←neg_mul,←add_mul]
  split_ifs with h
  · subst s;simp
  · exact sum_eq_zero_of_ne_one (isPrimitive_stdAddChar D (show r + -s ≠ 0 by simpa only [←sub_eq_add_neg] using sub_ne_zero.mpr h))

/-- Matrix version with complex amplitudes and angular phase kept intact. -/
theorem residue_pairing {D:ℕ} [NeZero D] (a b:ZMod D→ℂ):
   (∑j:ZMod D,(∑ r:ZMod D,a r*stdAddChar (r*j))*
     conj (∑s:ZMod D,b s*stdAddChar (s*j)))=(D:ℂ)*∑r:ZMod D,a r*conj (b r):=by
  simp only [map_sum,map_mul,Finset.sum_mul,Finset.mul_sum]
  rw[Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro r hr
  rw[Finset.sum_comm]
  have h (s:ZMod D): (∑j:ZMod D, a s*stdAddChar (s*j)*(conj (b r)*conj (stdAddChar (r*j))))=
        if s=r then (D:ℂ)*(a s*conj (b r)) else 0 :=by
    calc
      _=(a s*conj (b r))*∑j:ZMod D,stdAddChar (s*j)*conj (stdAddChar (r*j)):=by
        rw[Finset.mul_sum];apply sum_congr rfl;intro j _;ring
      _=_:=by rw[ring_orthogonal];split_ifs <;> ring
  change (∑s:ZMod D, ∑j:ZMod D, (a s * stdAddChar (s*j))*(conj (b r)*conj (stdAddChar (r*j))))=_
  simp_rw [h]
  simp

theorem residue_parseval {D:ℕ} [NeZero D] (a:ZMod D→ℂ):
    (∑j:ZMod D,‖∑r:ZMod D,a r*stdAddChar (r*j)‖^2)=(D:ℝ)*∑r:ZMod D,‖a r‖^2:=by
  have h:=residue_pairing a a
  simp only [Complex.mul_conj,←Complex.sq_norm,←Complex.ofReal_sum,←Complex.ofReal_natCast,←Complex.ofReal_mul] at h
  exact Complex.ofReal_injective h

/-- Bundle signed integer orders by their actual residue; two orders in a
class can interfere, so they are summed before the norm is squared. -/
theorem sampled_ring_energy {D:ℕ} [NeZero D] {ι:Type*}[Fintype ι]
    (m:ι→ℤ) (a:ι→ℂ) :
    (∑j:ZMod D,‖∑i:ι,a i*stdAddChar ((m i:ZMod D)*j)‖^2) =
       (D:ℝ)*∑r:ZMod D,‖∑i∈Finset.univ.filter (fun i=>(m i:ZMod D)=r),a i‖^2:=by
  classical
  rw [←residue_parseval]
  apply sum_congr rfl
  intro j _
  apply congrArg (fun z:ℂ=>‖z‖^2)
  rw [←Finset.sum_fiberwise Finset.univ (fun i=>(m i:ZMod D)) (fun i=>a i*stdAddChar ((m i:ZMod D)*j))]
  apply sum_congr rfl
  intro r _
  rw[Finset.sum_mul];apply sum_congr rfl
  intro i hi
  rw[(Finset.mem_filter.mp hi).2]

end
end SphericalDesigns.Construction
