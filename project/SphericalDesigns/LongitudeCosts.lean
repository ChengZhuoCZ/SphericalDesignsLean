import SphericalDesigns.StaggeredYoung
namespace SphericalDesigns.Construction.Staggered
open Finset SphereCert.Support
noncomputable section
/-- The two monotone alias branches beyond the nearest neighbors have a
degree-independent reciprocal-square total. All estimates are for a finite
subset, so zero padding the truncated harmonic degrees is unnecessary. -/
def tailWeight(k:ℤ):ℝ:=1/(|(k:ℝ)|-1)^2
def outside(K:ℕ):Finset ℤ:=(range K).image (fun j:ℕ=>(j:ℤ)+2) ∪ (range K).image (fun j:ℕ=>-((j:ℤ)+2))
lemma outer_count(K:ℕ):∑k∈outside K,tailWeight k=2*residueTail K:=by
 classical
 have d:Disjoint ((range K).image (fun j:ℕ=>(j:ℤ)+2)) ((range K).image (fun j:ℕ=>-((j:ℤ)+2))):=by
  apply disjoint_left.mpr;intro x hp hm
  obtain ⟨a,ha,rfl⟩:=mem_image.mp hp
  obtain ⟨b,hb,e⟩:=mem_image.mp hm
  omega
 rw[outside,sum_union d,sum_image (fun a _ b _ e=>by omega),sum_image (fun a _ b _ e=>by omega)]
 have h(j:ℕ):tailWeight ((j:ℤ)+2)=1/((j:ℝ)+1)^2 ∧ tailWeight (-((j:ℤ)+2))=1/((j:ℝ)+1)^2:=by
   unfold tailWeight;push_cast;rw[abs_neg,abs_of_nonneg (by positivity)]
   constructor <;> congr 2 <;>ring
 simp_rw[fun j=>(h j).1,fun j=>(h j).2];unfold residueTail;ring
lemma outside_mem {K:ℕ}{k:ℤ}(lo:2≤|k|)(hi:|k|≤(K:ℤ)+1):k∈outside K:=by
 rw[outside,mem_union]
 by_cases p:0≤k
 · left;apply mem_image.mpr;rw[abs_of_nonneg p] at lo hi
   exact ⟨k.toNat-2,mem_range.mpr (by omega),by omega⟩
 · right;apply mem_image.mpr;rw[abs_of_neg (by omega: k<0)] at lo hi
   exact ⟨(-k).toNat-2,mem_range.mpr (by omega),by omega⟩
theorem outside_recip {K:ℕ}(s:Finset ℤ)(lo:∀k∈s,2≤|k|)(hi:∀k∈s,|k|≤(K:ℤ)+1):
 ∑k∈s,tailWeight k ≤ 10/3:=by
 have h:s⊆outside K:=fun k hk=>outside_mem (lo k hk) (hi k hk)
 have z:=sum_le_sum_of_subset_of_nonneg (f:=tailWeight) h (fun k _ _ => by unfold tailWeight;positivity)
 rw[outer_count] at z;linarith[residue_tail_bound K]
/-- Precise rational checks used by every p.16-17 nontrivial choice. price
is the upper bound for the single neighboring reciprocal price, and both full
tails together cost at most 10/3 units. -/
structure Good (beta small large:ℝ) : Prop where
  bp:0<beta
  bt:beta<1
  sp:0<small
  lp:0<large
  feasible: beta/(1-beta)*(1/small+(1+10/3)/large)≤1
theorem pair_prices:
 Good (32/100) (588236/1000000) (1036/100) ∧
 Good (135/1000) (16/100) 100 ∧ Good (27/100) (378/1000) 100 ∧
 Good (82/1000) (91/1000) 100 ∧ Good (16/100) (194/1000) 100 ∧
 Good (2/10) (27/100) 30:=by
 repeat' constructor <;>norm_num
theorem middle_prices:
 Good (25/1000) (28/1000) 4 ∧ Good (12/1000) (131/10000) 4 ∧
 Good (8/1000) (87/10000) 4 ∧ Good (53/10000) (58/10000) 4 ∧
 Good (33/10000) (36/10000) 4 ∧ Good (25/10000) (27/10000) 4:=by
 repeat' constructor <;>norm_num
theorem closest_prices:
 (3/5:ℝ)/(1-3/5)*(2/(15/4)+(10/3)/33)<1:=by norm_num
#print axioms outside_recip
#print axioms pair_prices
#print axioms middle_prices
end
end SphericalDesigns.Construction.Staggered
