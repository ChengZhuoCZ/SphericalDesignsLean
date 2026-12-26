import SphericalDesigns.RealFiniteRing
namespace SphericalDesigns.Construction
open Finset Complex ZMod
open scoped ComplexConjugate
noncomputable section
variable {N:ℕ} [NeZero N] {I K:Type*} [Fintype I] [Fintype K] [DecidableEq K]
def groupAmp (key:I→K)(a:I→ℂ)(k:K):ℂ:=∑i∈univ.filter (fun i=>key i=k),a i
lemma group_modulo (o:K→ZMod N)(key:I→K)(a:I→ℂ)(r:ZMod N):
 phaseFold (fun i=>o (key i)) a r=phaseFold o (groupAmp key a) r:=by
 classical
 unfold phaseFold
 rw[←sum_fiberwise univ key (fun i=>((if o (key i)=r then a i else 0)+(if -o (key i)=r then conj (a i) else 0))/2)]
 apply sum_congr rfl;intro k _
 unfold groupAmp
 rw[map_sum,←sum_div]
 have u(i:I)(hi:i∈univ.filter (fun i=>key i=k)):key i=k:=(mem_filter.mp hi).2
 congr 1
 calc
  _ = ∑ i ∈ univ.filter (fun i => key i=k), ((if o k = r then a i else 0)+(if -o k=r then conj (a i) else 0)) := by
     apply sum_congr rfl;intro i hi;rw [u i hi]
  _ = _ := by
     by_cases p:o k=r <;> by_cases n:-o k=r <;> simp [p,n,sum_add_distrib]
/-- A signed residue list can cancel internally, so each sign's *complete*
degree sum is kept before applying a lower bound or a squared norm. -/
lemma signed_decomposition (o:K→ZMod N)(a:K→ℂ)(r:ZMod N):
 phaseFold o a r=(∑k∈univ.filter (fun k=>o k=r),a k)/2+
     (∑k∈univ.filter (fun k=>-o k=r),conj (a k))/2:=by
 classical
 unfold phaseFold
 rw[←sum_div,sum_add_distrib,add_div]
 simp only[sum_filter]
#print axioms group_modulo
#print axioms signed_decomposition
end
end SphericalDesigns.Construction
