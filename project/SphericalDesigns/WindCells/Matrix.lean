import SphericalDesigns.SignedGram
namespace SphericalDesigns.Mask.Local
open Finset
open SphericalDesigns.GramCertificate
noncomputable section
set_option maxHeartbeats 900000
/-- Positive dominance is checked before forming a signed quadrature rule;
off-diagonal absolute values refer to the sum, not each summand separately. -/
theorem diag_dominance {J:Type*}[Fintype J][DecidableEq J]
 (A:J→J→ℝ)(sym:∀i j,A i j=A j i)(dom:∀i,(∑j,if i=j then 0 else |A i j|)≤A i i)
 (v:J→ℝ):0≤form A v:=by
 let R:=∑i,|A i i|
 let B:=fun i j=>A i j-if i=j then R else 0
 have br(i:J):A i i≤R:= (le_abs_self _).trans (single_le_sum (f:=fun j:J=>|A j j|) (fun i _=>abs_nonneg _) (mem_univ i))
 have bs(i j:J):B i j=B j i:=by
  by_cases h:i=j
  · subst j;rfl
  · simp only[B,if_neg h,if_neg (Ne.symm h),sub_zero];exact sym i j
 have row(i:J):(∑j,|B i j|)≤R:=by
  have e(j:J):|B i j|=(if i=j then R-A i i else 0)+(if i=j then 0 else |A i j|):=by
   dsimp[B];by_cases h:i=j
   · subst j;simp only[ite_true,add_zero,abs_of_nonpos (sub_nonpos.mpr (br _))];ring
   · simp[h]
  simp_rw[e];rw[sum_add_distrib];simpa using (by linarith[dom i]:R-A i i+(∑j,if i=j then 0 else |A i j|)≤R)
 have h:=form_row_lower B R bs row v
 have eq:form B v=form A v-R*(∑i,v i^2):=by
  unfold form;dsimp[B];simp only[sub_mul,sum_sub_distrib,ite_mul,zero_mul,mul_sum]
  congr 1;apply sum_congr rfl;intro i _;simp[pow_two,mul_assoc]
 linarith only[h,eq]
#print axioms diag_dominance
end
end SphericalDesigns.Mask.Local
