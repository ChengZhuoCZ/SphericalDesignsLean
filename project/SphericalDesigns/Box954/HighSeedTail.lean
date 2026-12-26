import SphericalDesigns.Box954.LanePopulation
import SphericalDesigns.WeightedLanes
import SphericalDesigns.TrueLanePower
import Mathlib.Algebra.Order.Field.GeomSum
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 750000
def chartResidual(q:chartCell)(m l:ℕ):ℂ:=
 ∑i:CloudVertex,measuredMode m (l-m) (seed954 (globalOffset q) i)
def normalizedLane(q:chartCell)(i:Slot)(m l:ℕ):ℂ:=
 if 0<pop i ∧ pop i∣m then measuredMode m (l-m) (latlon (siteAngle q i.1 i.2) (anchorAngle (pop i) (alpha i))) else 0
lemma sparse_weight(n m k:ℕ)(θ b:ℝ):sparseSource n m k θ b=
 (n:ℂ)*(if 0<n ∧ n∣m then measuredMode m k (latlon θ (anchorAngle n b)) else 0):=by
 by_cases a:n=0
 · subst n;simp[sparseSource]
 · simp[sparseSource,a,Nat.pos_of_ne_zero a]
lemma chart_decompose(q:chartCell)(m l:ℕ):chartResidual q m l=∑i:Slot,(pop i:ℂ)*normalizedLane q i m l:=by
 rw[chartResidual,original_seed_alias,Fintype.sum_prod_type]
 apply sum_congr rfl;intro j _
 simp only[Fintype.sum_bool,pop,normalizedLane,alpha,if_true,Bool.false_eq_true,if_false,sparse_weight]
theorem oneOrder(q:chartCell)(j:ℕ):(∑l∈Ico (j+1) 954,‖chartResidual q (j+1) l‖^2)≤
 (910116:ℝ)^2*(2*(2/((j:ℝ)+1)*(18/25)^(j+1))):=by
 simp_rw[chart_decompose]
 rw[←show ((∑i:Slot,pop i:ℕ):ℝ)=910116 by exact_mod_cast total_pop]
 apply lane_aggregate
 intro i
 unfold normalizedLane
 by_cases a:0<pop i ∧ pop i∣j+1
 · simp only[if_pos a]
   exact measured_lane_power 954 j (by decide) _ _ ((slot_cone q i a.1).trans (by exact_mod_cast Nat.le_of_dvd (Nat.succ_pos j) a.2))
 · simp only[if_neg a,norm_zero,zero_pow (by decide:2≠0),sum_const_zero]
   positivity
/-- Full actual positive-frequency vectors, with true ring-phase cancellation;
the complex squared norm includes both original real channels. -/
theorem high_actual(q:chartCell):(∑m∈Ico 160 954,∑l∈Ico m 954,‖chartResidual q m l‖^2)<(11/10000000:ℝ)^2:=by
 let a:ℝ:=18/25
 let c:ℝ:=2*(910116:ℝ)^2*(2/160)
 have p:0≤c:=by norm_num[c]
 have single(m:ℕ)(hm:m∈Ico 160 954):(∑l∈Ico m 954,‖chartResidual q m l‖^2)≤c*a^m:=by
  have hm0:= (mem_Ico.mp hm).1
  obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (show m≠0 by omega)
  have d:(160:ℝ)≤(k:ℝ)+1:=by exact_mod_cast hm0
  have rat:=div_le_div_of_nonneg_left (show 0≤(2:ℝ) by norm_num) (show (0:ℝ)<160 by norm_num) d
  apply (oneOrder q k).trans;dsimp[c,a]
  nlinarith only[mul_le_mul_of_nonneg_right rat (pow_nonneg (by norm_num:0≤(18/25:ℝ)) (k+1))]
 have geo:=@geom_sum_Ico_le_of_lt_one ℝ _ _ _ a 160 954 (by norm_num[a]) (by norm_num[a])
 calc
  _ ≤ ∑m∈Ico 160 954,c*a^m:=sum_le_sum single
  _ ≤ c*(a^160/(1-a)):=by rw[←mul_sum];exact mul_le_mul_of_nonneg_left geo p
  _ < _ := by simpa only[c,a,mul_div_assoc] using aggregate_tail_budget
#print axioms high_actual
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
