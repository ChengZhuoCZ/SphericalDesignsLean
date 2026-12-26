import SphericalDesigns.Direct954.Residual
import SphericalDesigns.EndpointFiniteMatrix
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset
set_option maxHeartbeats 1200000
theorem finite_sum {A:Type*}[AddCommMonoid A](n:ℕ)(f:ℕ→A):
 ((List.range n).map f).sum=∑i:Fin n,f i:=by
 rw[←List.map_coe_finRange, List.map_map,←List.ofFn_eq_map,Fin.sum_ofFn];rfl
def strip:= (Finset.range 250).filter fun i=> i%125<32
theorem slots: (Finset.range 64).image slot=strip:=by decide +kernel
theorem slots_inj:Set.InjOn slot (Finset.range 64):=by
 intro i hi j hj; simp only[mem_coe,mem_range] at hi hj
 unfold slot;split_ifs <;> omega
theorem loc_slot(i:ℕ)(hi:i<64):loc (slot i)=i:=by unfold loc slot;split_ifs <;> omega
lemma corr_sum(i:ℕ)(f:ℕ→ℤ):
 (∑p∈range 250,UC i p*f p)=∑p∈range 64,U i p*f (slot p):=by
 have h:∑p∈range 250,UC i p*f p=∑p∈strip,U i (loc p)*f p:=by
  unfold strip UC;rw[sum_filter];apply sum_congr rfl;intro p _;split_ifs <;>simp_all
 rw[h,←slots,sum_image (fun a ha b hb=>slots_inj ha hb)]
 apply sum_congr rfl;intro p hp;rw[loc_slot p (mem_range.mp hp)]
theorem raw_residual(i j:Fin 250):
 rowWord i j=di i j*(sc*sq0)-
  ∑p:Fin 250,coeffQ i p*cellT p j:=by
 have dsum: (∑p:Fin 250,di i p*sq0*cellT p j)=sq0*cellT i j:=by
  simp only [di,Fin.ext_iff.symm,ite_mul,one_mul,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,ite_true]
 rw[show (∑p:Fin 250,coeffQ i p*cellT p j)= (∑p:Fin 250,di i p*sq0*cellT p j)+(∑p:Fin 250,UC i p*cellT p j) by
       simp only [coeffQ,add_mul,sum_add_distrib],dsum]
 rw[Fin.sum_univ_eq_sum_range (fun p=>UC i p*cellT p j),corr_sum i (fun p=>cellT p j)]
 unfold rowWord
 by_cases h:i.val%125<32
 · rw[if_pos h,finite_sum,Fin.sum_univ_eq_sum_range (fun p=>U i p*cellT (slot p) j)];ring
 · have z:∑p∈range 64,U i p*cellT (slot p) j=0:=by simp[U,h]
   rw[if_neg h,z];ring
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
