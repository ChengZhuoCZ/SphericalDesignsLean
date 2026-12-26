import SphericalDesigns.Box954.HighSeedTail
import SphericalDesigns.Box954.StrongCone
import SphericalDesigns.Box954.InitialMask
import SphericalDesigns.GenericLaneRate
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 850000
def proper(i:Slot)(m:ℕ):Prop:=0<pop i ∧ pop i∣m ∧ pop i<m
instance(i:Slot)(m:ℕ):Decidable (proper i m):=by unfold proper;infer_instance
def weight(i:Slot)(m:ℕ):ℕ:=if proper i m then pop i else 0
def bare(q:chartCell)(i:Slot)(m l:ℕ):ℂ:=if proper i m then measuredMode m (l-m)
 (latlon (siteAngle q i.1 i.2) (anchorAngle (pop i) (alpha i))) else 0
def properPart(q:chartCell)(m l:ℕ):ℂ:=∑i:Slot,(weight i m:ℂ)*bare q i m l
def firstPart(q:chartCell)(m l:ℕ):ℂ:=
 ∑i:Slot,if pop i=m then (pop i:ℂ)*normalizedLane q i m l else 0
theorem exact_partition(q:chartCell){m:ℕ}(positive:0<m)(l:ℕ):
 chartResidual q m l=firstPart q m l+properPart q m l:=by
 rw[chart_decompose,firstPart,properPart,←sum_add_distrib]
 apply sum_congr rfl;intro i _
 by_cases z:pop i=m
 · simp[proper,bare,weight,z]
 by_cases active:0<pop i ∧ pop i∣m
 · have lt:pop i<m:=lt_of_le_of_ne (Nat.le_of_dvd positive active.2) z
   simp[weight,bare,normalizedLane,proper,z,active.1,active.2,lt]
 · by_cases act:proper i m
   · exact False.elim (active ⟨act.1,act.2.1⟩)
   · simp[weight,bare,normalizedLane,active,act,z]
lemma twice_lt(i:Slot){m:ℕ}(pr:proper i m):2*pop i≤m:=by
 obtain ⟨k,hk⟩:=pr.2.1
 have kp:2≤k:=by
  by_contra! h
  have a:=pr.2.2
  interval_cases k <;>simp_all
 simpa only[hk,mul_comm (pop i) k,mul_comm (pop i) 2] using Nat.mul_le_mul_left (pop i) kp
lemma min_pop(i:Slot)(nz:0<pop i):13≤pop i:=by
 have validp:valid (pop i)=true:=by
  rcases i with ⟨j,b⟩;cases b
  · exact (actual_sizes j).2
  · exact (actual_sizes j).1
 by_contra! h
 have mem:pop i∈sizes:=by
  simpa [valid,nz.ne',show ¬953<pop i by omega] using validp
 have tbl:sizes.all (fun n=>decide (13≤n))=true:=by decide +kernel
 exact (not_le.mpr h) (of_decide_eq_true ((List.all_eq_true.mp tbl) (pop i) mem))
lemma low_vanish(q:chartCell){m:ℕ}(hm:m<26)(l:ℕ):properPart q m l=0:=by
 apply sum_eq_zero;intro i _
 have bad:¬proper i m:=fun pr=>by have hh:=twice_lt i pr;have nn:=min_pop i pr.1;omega
 simp[weight,bad]
lemma proper_population(m:ℕ):((∑i:Slot,weight i m:ℕ):ℝ)≤504*m:=by
 have each(i:Slot):2*weight i m≤m:=by
  by_cases h:proper i m
  · simpa[weight,h] using twice_lt i h
  · simp[weight,h]
 have sum:=sum_le_sum (s:=(univ:Finset Slot)) (fun i _=>each i)
 have card:Fintype.card Slot=1008:=by simp only[Slot,Fintype.card_prod,Fintype.card_fin,Fintype.card_bool]
 simp only[←mul_sum,sum_const,card_univ,card,nsmul_eq_mul] at sum
 exact_mod_cast (show (∑i:Slot,weight i m)≤504*m by omega)
lemma proper_single(q:chartCell)(j:ℕ):
 (∑l∈Ico (j+1) 954,‖properPart q (j+1) l‖^2) ≤
 4*504^2*((j:ℝ)+1)*(43/200)^(j+1):=by
 have p:0<(j:ℝ)+1:=by positivity
 have h(i:Slot):(∑l∈Ico (j+1) 954,‖bare q i (j+1) l‖^2)≤2*(2/((j:ℝ)+1)*(43/200)^(j+1)):=by
  by_cases pr:proper i (j+1)
  · simp only[bare,if_pos pr]
    apply measured_lane_general (r:=11/2) (u:=143/50) 954 j (by decide) _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) strong_rate
    have h2:2*(pop i:ℝ)≤((j+1:ℕ):ℝ):=by exact_mod_cast twice_lt i pr
    linarith only[strong_slot q i pr.1,h2]
  · simp[bare,pr];positivity
 have C:=lane_aggregate (Ico (j+1) 954) (fun i=>weight i (j+1)) (fun i l=>bare q i (j+1) l) h
 apply C.trans
 have P:=pow_le_pow_left₀ (Nat.cast_nonneg _) (proper_population (j+1)) 2
 apply (mul_le_mul_of_nonneg_right P (by positivity)).trans_eq
 push_cast
 field_simp[p.ne'] <;>ring
#print axioms exact_partition
#print axioms proper_single
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
