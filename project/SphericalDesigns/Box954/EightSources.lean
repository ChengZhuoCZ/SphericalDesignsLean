import SphericalDesigns.Box954.PrimaryTail
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
def firstEight(q:chartCell)(m l:Nat):ℂ:=if m∈hard then firstPart q m l else 0
def remainder(q:chartCell)(m l:Nat):ℂ:=chartResidual q m l-firstEight q m l
theorem mass_decomposition(q:chartCell)(m l:Nat):chartResidual q m l=firstEight q m l+remainder q m l:=by
 unfold remainder;ring
private lemma two_square(a b:ℂ):‖a+b‖^2≤2*‖a‖^2+2*‖b‖^2:=by
 have h:=sq_le_sq₀ (norm_nonneg _) (add_nonneg (norm_nonneg _) (norm_nonneg _))|>.mpr (norm_add_le a b)
 nlinarith only[h,sq_nonneg (‖a‖-‖b‖)]
lemma decomposition_low(q:chartCell){m:ℕ}(pos:0<m)(l:ℕ):
 remainder q m l=primaryRest q m l+properPart q m l:=by
 rw[remainder,exact_partition q pos,firstEight,primaryRest];split <;>ring
private lemma large_no_hard{m:ℕ}(hi:160≤m):m∉hard:=by
 simp only[hard,mem_insert,mem_singleton];omega

/-- The full unrounded physical initial residual, with just its eight leading
ring orders removed, lies within the manuscript's 1e-4 ordinary norm budget.
No matrix estimate, per-order seed witness, or floating calculation enters. -/
theorem all_but_eight(q:chartCell):
 (∑m∈Ico 1 954,∑l∈Ico m 954,‖remainder q m l‖^2)<(1/10000:ℝ)^2:=by
 let f:=fun m=> ∑l∈Ico m 954,‖primaryRest q m l‖^2
 let g:=fun m=> ∑l∈Ico m 954,‖properPart q m l‖^2
 have low: (∑m∈Ico 1 160,∑l∈Ico m 954,‖remainder q m l‖^2) ≤
    2*(∑m∈Ico 1 160,f m)+2*(∑m∈Ico 1 160,g m):=by
  simp only[mul_sum,←sum_add_distrib,f,g]
  apply sum_le_sum;intro m hm
  apply sum_le_sum;intro l _
  rw[decomposition_low q (mem_Ico.mp hm).1];exact two_square _ _
 have gbd:(∑m∈Ico 1 160,g m)≤∑m∈Ico 1 954,g m:=by
  apply sum_le_sum_of_subset_of_nonneg
  · intro m hm;exact mem_Ico.mpr ⟨(mem_Ico.mp hm).1,lt_trans (mem_Ico.mp hm).2 (by decide)⟩
  · intro m _ _;apply sum_nonneg;intro i _;exact sq_nonneg _
 have high: (∑m∈Ico 160 954,∑l∈Ico m 954,‖remainder q m l‖^2)=
    ∑m∈Ico 160 954,∑l∈Ico m 954,‖chartResidual q m l‖^2:=by
  apply sum_congr rfl;intro m hm
  simp only[remainder,firstEight,if_neg (large_no_hard (mem_Ico.mp hm).1),sub_zero]
 rw[←sum_Ico_consecutive (f:=fun m=>∑l∈Ico m 954,‖remainder q m l‖^2) (by decide:1≤160) (by decide:160≤954),high]
 have u:=primary_rest q
 have v:=secondary_all q
 have w:=high_actual q
 dsimp[f,g] at low gbd
 linarith only[low,gbd,u,v,w]
#print axioms all_but_eight
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
