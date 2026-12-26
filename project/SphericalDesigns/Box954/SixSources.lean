import SphericalDesigns.Box954.ShellMass
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
def six:Finset Nat:={13,15,24,34,42,50}
def rest6(q:chartCell)(m l:ℕ):ℂ:=if m∈six then 0 else firstPart q m l
def firstSix(q:chartCell)(m l:Nat):ℂ:=if m∈six then firstPart q m l else 0
def remainderSix(q:chartCell)(m l:Nat):ℂ:=chartResidual q m l-firstSix q m l
theorem six_decomposition(q:chartCell)(m l:Nat):chartResidual q m l=firstSix q m l+remainderSix q m l:=by
 unfold remainderSix;ring
private lemma sq_pair_6(a b:ℂ):‖a+b‖^2≤2*‖a‖^2+2*‖b‖^2:=by
 have h:=sq_le_sq₀ (norm_nonneg _) (add_nonneg (norm_nonneg _) (norm_nonneg _))|>.mpr (norm_add_le a b)
 nlinarith only[h,sq_nonneg (‖a‖-‖b‖)]
lemma decomposition_low6(q:chartCell){m:ℕ}(pos:0<m)(l:ℕ):
 remainderSix q m l=rest6 q m l+properPart q m l:=by
 rw[remainderSix,exact_partition q pos,firstSix,rest6];split <;>ring
private lemma above_six{m:ℕ}(hi:160≤m):m∉six:=by
 simp only[six,mem_insert,mem_singleton];omega

private lemma low_initial(q:chartCell):
 (∑m∈Ico 1 160,∑l∈Ico m 954,‖rest6 q m l‖^2)≤
 (63/1000000:ℝ)^2+(24/1000000:ℝ)^2+(8/1000000:ℝ)^2:=by
 let A:=fun m=>∑l∈Ico m 954,‖primaryRest q m l‖^2
 let F:=fun m=>∑l∈Ico m 954,‖firstPart q m l‖^2
 have h(m:ℕ):(∑l∈Ico m 954,‖rest6 q m l‖^2)=A m+(if m=60 then F 60 else 0)+(if m=68 then F 68 else 0):=by
  by_cases a:m=60
  · subst m;simp[A,F,primaryRest,rest6,hard,six]
  by_cases b:m=68
  · subst m;simp[A,F,primaryRest,rest6,hard,six]
  have eq:m∈hard ↔ m∈six:=by simp only [hard,six,mem_insert,mem_singleton];tauto
  simp only[if_neg a,if_neg b,add_zero,A,primaryRest,rest6,eq]
 simp_rw[h];rw[sum_add_distrib,sum_add_distrib]
 simp only[sum_ite_eq',show 60∈Ico 1 160 by decide,show 68∈Ico 1 160 by decide,if_true]
 exact add_le_add (add_le_add (primary_rest q).le (order60 q)) (order68 q)
/-- The full unrounded physical initial residual, with just its six leading
ring orders removed, lies within the manuscript's 1e-4 ordinary norm budget.
No matrix estimate, per-order seed witness, or floating calculation enters. -/
theorem all_but_six(q:chartCell):
 (∑m∈Ico 1 954,∑l∈Ico m 954,‖remainderSix q m l‖^2)<(1/10000:ℝ)^2:=by
 let f:=fun m=> ∑l∈Ico m 954,‖rest6 q m l‖^2
 let g:=fun m=> ∑l∈Ico m 954,‖properPart q m l‖^2
 have low: (∑m∈Ico 1 160,∑l∈Ico m 954,‖remainderSix q m l‖^2) ≤
    2*(∑m∈Ico 1 160,f m)+2*(∑m∈Ico 1 160,g m):=by
  simp only[mul_sum,←sum_add_distrib,f,g]
  apply sum_le_sum;intro m hm
  apply sum_le_sum;intro l _
  rw[decomposition_low6 q (mem_Ico.mp hm).1];exact sq_pair_6 _ _
 have gbd:(∑m∈Ico 1 160,g m)≤∑m∈Ico 1 954,g m:=by
  apply sum_le_sum_of_subset_of_nonneg
  · intro m hm;exact mem_Ico.mpr ⟨(mem_Ico.mp hm).1,lt_trans (mem_Ico.mp hm).2 (by decide)⟩
  · intro m _ _;apply sum_nonneg;intro i _;exact sq_nonneg _
 have high: (∑m∈Ico 160 954,∑l∈Ico m 954,‖remainderSix q m l‖^2)=
    ∑m∈Ico 160 954,∑l∈Ico m 954,‖chartResidual q m l‖^2:=by
  apply sum_congr rfl;intro m hm
  simp only[remainderSix,firstSix,if_neg (above_six (mem_Ico.mp hm).1),sub_zero]
 rw[←sum_Ico_consecutive (f:=fun m=>∑l∈Ico m 954,‖remainderSix q m l‖^2) (by decide:1≤160) (by decide:160≤954),high]
 have u:=low_initial q
 have v:=secondary_all q
 have w:=high_actual q
 dsimp[f,g] at low gbd
 linarith only[low,gbd,u,v,w]
#print axioms all_but_six
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
