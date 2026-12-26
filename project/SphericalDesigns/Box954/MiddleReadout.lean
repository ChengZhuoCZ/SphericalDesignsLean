import SphericalDesigns.Box954.WindowReadout
import SphericalDesigns.Box954.RealZones
import SphericalDesigns.SourceSolve954.Rows
import SphericalDesigns.Box954.Dual.Linear
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 65536
def pickExt (s:Bool)(u:Node→ℝ)(l:Fin 183):ℂ:=
 let i:=given (g:=middle 4) s ⟨l.val,by rw[g_id];omega⟩
 (sgn i*u i:ℝ)
lemma lookup_near (d:Fin 58)(k:Fin 250)(s:Bool)(u:Node→ℝ):
 liftInput (d.val:ℤ) u s (offs k)=extendWindow (pickExt s u) ((d.val:ℤ)-offs k):=by
 let q:ℤ:=(d.val:ℤ)-offs k
 have hi:q<183:=by dsimp[q,offs];omega
 have lo: -125≤q:=by dsimp[q,offs];omega
 by_cases good:0≤q
 · have em:q%1009=q:=Int.emod_eq_of_lt good (by omega)
   have w:q.toNat<middle 4+250:=by rw[g_id];omega
   change (match (if h:(q%1009).toNat<middle 4+250 then some (given s ⟨(q%1009).toNat,h⟩) else none) with
     | none=>0 | some i=>(sgn i*u i:ℝ):ℂ)=extendWindow (pickExt s u) q
   rw[em,dif_pos w,extendWindow,dif_pos ⟨good,hi⟩];rfl
 · have ou:¬(q%1009).toNat<middle 4+250:=by rw[g_id];omega
   unfold liftInput lookupN;change (match (if h:(q%1009).toNat<middle 4+250 then some (given s ⟨(q%1009).toNat,h⟩) else none) with
     | none=>0 | some i=>(sgn i*u i:ℝ):ℂ)=_
   rw[dif_neg ou,extendWindow,dif_neg (fun z=>good z.1)]
lemma recovery_linear(r c:Bool)(x:ℤ):
 (∑i:Fin 250,if x=offs i then (center i.val r c:ℂ) else 0)=(under r c x:ℂ):=by
 classical
 by_cases h: -125≤x ∧ x<125
 · let i:Fin 250:=⟨(x+125).toNat,by omega⟩
   have eq:x=offs i:=by dsimp[offs,i];omega
   rw[under,if_pos h,Finset.sum_eq_single i,if_pos eq]
   · intro j _ ne;apply if_neg;intro same;apply ne;apply Fin.ext;unfold offs at *;omega
   · exact fun z=>False.elim (z (mem_univ i))
 · rw[under,if_neg h,Int.cast_zero];apply sum_eq_zero;intro i _;apply if_neg
   intro same;apply h;unfold offs at same;omega
lemma profile_linear(r s:Bool)(d:Fin 58)(u:Node→ℝ):
 finiteAct r s (liftInput d.val u s) =
 (∑j:Fin 183,(under r s ((d.val:ℤ)-(j.val:ℤ)):ℂ)*pickExt s u j)/2^48:=by
 classical
 let f:ℤ→ℂ:=fun k=>core r s k*liftInput (d.val:ℤ) u s k
 have ofr:(∑k∈retained 125,f k)=∑i:Fin 250,f (offs i):=by
   unfold retained offs;rw[Fin.sum_univ_eq_sum_range (fun i:ℕ=>f ((i:ℤ)-125)),Int.Ico_eq_finset_map,sum_map]
   apply sum_congr (by decide +kernel);intro i _;congr 1
 change (∑k∈retained 125,f k)=_;rw[ofr,Finset.sum_div]
 have un(i:Fin 250): f (offs i)=(center i.val r s:ℂ)*extendWindow (pickExt s u) ((d.val:ℤ)-offs i)/2^48:=by
   unfold f core;rw[lookup_near,show (offs i+125).toNat=i.val by unfold offs;omega];ring
 simp_rw[un];rw[←Finset.sum_div,←Finset.sum_div];congr 1
 simp_rw[expand_window,mul_sum];rw[sum_comm];apply sum_congr rfl;intro j _
 rw[←recovery_linear r s,Finset.sum_mul];apply sum_congr rfl;intro i _
 by_cases p:(d.val:ℤ)-offs i=(j.val:ℤ)
 · rw[if_pos p,if_pos (by omega)]
 · rw[if_neg p,if_neg (by omega),mul_zero,zero_mul]
#print axioms profile_linear
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
