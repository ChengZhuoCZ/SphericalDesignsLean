import SphericalDesigns.Box954.FirstCount
import SphericalDesigns.PrimaryLaneRate
import SphericalDesigns.Box954.SecondaryTail
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 16384
def firstBare(q:chartCell)(i:Slot)(m l:ℕ):ℂ:=if pop i=m then
 measuredMode m (l-m) (latlon (siteAngle q i.1 i.2) (anchorAngle (pop i) (alpha i))) else 0
theorem first_single(q:chartCell)(j:ℕ)(lt:j+1<160):
 (∑l∈Ico (j+1) 954,‖firstPart q (j+1) l‖^2)≤64*((j:ℝ)+1)*(87/125)^(j+1):=by
 have p:0<(j:ℝ)+1:=by positivity
 have eq(l:ℕ):firstPart q (j+1) l=∑i:Slot,(firstWeight i (j+1):ℂ)*firstBare q i (j+1) l:=by
  apply sum_congr rfl;intro i _
  by_cases h:pop i=j+1 <;> simp[firstWeight,firstBare,h,normalizedLane]
 have h(i:Slot):(∑l∈Ico (j+1) 954,‖firstBare q i (j+1) l‖^2)≤2*(2/((j:ℝ)+1)*(87/125)^(j+1)):=by
  by_cases hz:pop i=j+1
  · simp only[firstBare,if_pos hz]
    apply measured_lane_general (r:=49/20) (u:=143/100) 954 j (by decide) _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) primary_rate
    simpa only[hz] using strong_slot q i (show 0<pop i by omega)
  · simp[firstBare,hz];positivity
 simp_rw[eq]
 apply (lane_aggregate _ (fun i=>firstWeight i (j+1)) (fun i l=>firstBare q i (j+1) l) h).trans
 have hP:((∑i:Slot, firstWeight i (j+1):ℕ):ℝ)≤4*((j:ℝ)+1):=by exact_mod_cast first_population (Nat.succ_pos j) lt
 have P:=pow_le_pow_left₀ (Nat.cast_nonneg _) hP 2
 apply (mul_le_mul_of_nonneg_right P (by positivity)).trans_eq
 field_simp[p.ne'] <;> ring

def hard:Finset Nat:={13,15,24,34,42,50,60,68}
def medium:Finset Nat:={77,86,95,104,112,122,130,139,147,157}
lemma all_low(m:Fin 160):firstActive m.val=true → m.val∈hard ∨ m.val∈medium:=by
 revert m;decide +kernel
def energyMaj(m:ℕ):ℝ:=64*(m:ℝ)*(87/125)^m
theorem finite_medium:(∑m∈medium,energyMaj m)<(63/1000000:ℝ)^2:=by
 norm_num [medium,energyMaj,Finset.sum_insert,Finset.sum_singleton]

def primaryRest(q:chartCell)(m l:ℕ):ℂ:=if m∈hard then 0 else firstPart q m l
theorem primary_rest(q:chartCell):
 (∑m∈Ico 1 160,∑l∈Ico m 954,‖primaryRest q m l‖^2)<(63/1000000:ℝ)^2:=by
 have one(m:ℕ)(hm:m∈Ico 1 160):(∑l∈Ico m 954,‖primaryRest q m l‖^2) ≤ (if m∈medium then energyMaj m else 0):=by
  have pos:= (mem_Ico.mp hm).1;have lt:=(mem_Ico.mp hm).2
  by_cases h:m∈hard
  · simp[primaryRest,h];split <;>simp[energyMaj] <;>positivity
  by_cases act:firstActive m=true
  · have mid:=(all_low ⟨m,lt⟩ act).resolve_left h
    obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (show m≠0 by omega)
    simpa only[primaryRest,if_neg h,if_pos mid,energyMaj,Nat.cast_succ] using first_single q k lt
  · have no:=first_absence q (m:=m) pos lt (by simpa only [Bool.not_eq_true] using act)
    simp[primaryRest,h,no];split <;>simp[energyMaj] <;>positivity
 calc
  _ ≤ ∑m∈Ico 1 160,if m∈medium then energyMaj m else 0:=sum_le_sum one
  _ ≤ ∑m∈medium,energyMaj m:=by
    rw[←sum_filter]
    apply sum_le_sum_of_subset_of_nonneg
    · intro n hn;exact (mem_filter.mp hn).2
    · intro n _ _;unfold energyMaj;positivity
  _ < _:=finite_medium
#print axioms first_single
#print axioms primary_rest
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
