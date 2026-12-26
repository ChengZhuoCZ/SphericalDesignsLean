import SphericalDesigns.StaggeredYoung
namespace SphericalDesigns.Construction.Staggered
open Finset
noncomputable section
/-- An admissible diagonal minorant restricts to a finite subset of
frequencies. No assumption that the originally selected frequency is
actually present: if absent its zero-padded entry simply vanishes. -/
theorem subsetFits {I:Type*}[DecidableEq I](s t:Finset I)(hsub:s⊆t)(w:I→ℝ)(h:Fits t w):Fits s w:=by
 classical
 cases h with
 | discard hn=> exact .discard fun i hi=>hn i (hsub hi)
 | sole i he hi=>
   subst t
   by_cases e:i∈s
   · exact .sole i (subset_antisymm hsub (singleton_subset_iff.mpr e)) hi
   · apply Fits.discard;intro j hj
     have a:j=i:=mem_singleton.mp (hsub hj)
     exact False.elim (e (a ▸ hj))
 | cost i hi b p bp bt own pp cost other=>
   by_cases e:i∈s
   · have es:s.erase i⊆_:=erase_subset_erase i hsub
     refine .cost i e b p bp bt own (fun j hj=>pp j (es hj)) ?_ (fun j hj=>other j (es hj))
     exact (sum_le_sum_of_subset_of_nonneg es (fun j hj _=>one_div_nonneg.mpr (pp j hj).le)).trans cost
   · exact .discard (fun j hj=>by
        have hji:j≠i:=fun k=>e (k ▸ hj)
        have hh:=mem_erase.mpr ⟨hji,hsub hj⟩
        exact (other j hh).trans (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (div_nonneg bp.le (sub_nonneg.mpr bt.le))) (pp j hh).le))
theorem fits_reindex {I J:Type*}[DecidableEq I][DecidableEq J](s:Finset I)(c:Finset J)(k:I→J)(inj:Set.InjOn k s)
 (inc:∀i∈s,k i∈c)(w:J→ℝ)(h:Fits c w):Fits s (fun i=>w (k i)):=by
 classical
 have h':Fits (s.image k) w:=subsetFits _ _ (by intro j hj;obtain ⟨i,hi,rfl⟩:=mem_image.mp hj;exact inc i hi) _ h
 cases h' with
 | discard x=>exact .discard (fun i hi=>x (k i) (mem_image_of_mem _ hi))
 | sole j e hj=>
   have ze:j∈s.image k:=by rw[e];simp
   obtain ⟨i,hi,rfl⟩:=mem_image.mp ze
   have eq:s={i}:=by
     ext v;constructor
     · intro hv;apply mem_singleton.mpr;apply inj hv hi
       exact mem_singleton.mp (e ▸ mem_image_of_mem k hv)
     · intro h;rw[mem_singleton.mp h];exact hi
   exact .sole i eq hj
 | cost j hj b p bp bt own pp budget other=>
   obtain ⟨i,hi,rfl⟩:=mem_image.mp hj
   have em(v:I)(hv:v∈s.erase i):k v∈(s.image k).erase (k i):=
     mem_erase.mpr ⟨fun e=>(mem_erase.mp hv).1 (inj (mem_erase.mp hv).2 hi e),mem_image_of_mem _ (mem_erase.mp hv).2⟩
   refine .cost i hi b (fun v=>p (k v)) bp bt own (fun v hv=>pp _ (em v hv)) ?_
     (fun v hv=>other _ (em v hv))
   have z:((s.erase i).image k)⊆(s.image k).erase (k i):=by
     intro v h;obtain ⟨x,hx,rfl⟩:=mem_image.mp h;exact em x hx
   have inj':Set.InjOn k (s.erase i):=fun x hx y hy=>inj (mem_of_mem_erase hx) (mem_of_mem_erase hy)
   rw[←sum_image (f:=fun v=>1/p v) inj']
   exact (sum_le_sum_of_subset_of_nonneg z (fun v hv _=>one_div_nonneg.mpr (pp v hv).le)).trans budget
#print axioms fits_reindex
end
end SphericalDesigns.Construction.Staggered
