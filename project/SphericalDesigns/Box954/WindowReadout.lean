import SphericalDesigns.Box954.Stencils
import SphericalDesigns.Box954.PhysicalScan
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel.Characteristic.Direct954 Joint954
noncomputable section
set_option maxHeartbeats 1100000
def extendWindow{m:ℕ}(V:Fin m→ℂ)(j:ℤ):ℂ:=
 if h:0≤j ∧ j<m then V ⟨j.toNat,by omega⟩ else 0
lemma expand_window {m:ℕ}(V:Fin m→ℂ)(v:ℤ):
 extendWindow V v=∑j:Fin m,if v=(j.val:ℤ) then V j else 0:=by
 classical
 by_cases h:0≤v ∧ v<m
 · let j:Fin m:=⟨v.toNat,by omega⟩
   have p:v=(j.val:ℤ):=by dsimp[j];omega
   rw[extendWindow,dif_pos h,Finset.sum_eq_single j,if_pos p]
   · intro i _ hij;apply if_neg;intro w;apply hij;apply Fin.ext;omega
   · exact fun w=>False.elim (w (mem_univ j))
 · rw[extendWindow,dif_neg h];symm;apply sum_eq_zero
   intro j _;apply if_neg;intro w;apply h;rw[w];exact ⟨by positivity,by exact_mod_cast j.isLt⟩
lemma recover_k (c:Bool)(n:Fin 15)(x:ℤ):
 (∑i:Fin 250,if x=(i.val:ℤ)-125 then (cf c n.val i.val:ℂ) else 0)=(extterm c n x:ℂ):=by
 classical
 by_cases h:-125≤x ∧ x<125
 · let i:Fin 250:=⟨(x+125).toNat,by omega⟩
   have p:x=(i.val:ℤ)-125:=by dsimp[i];omega
   rw[extterm,if_pos h,Finset.sum_eq_single i,if_pos p]
   · intro j _ hji;apply if_neg;intro w;apply hji;apply Fin.ext;omega
   · exact fun w=>False.elim (w (mem_univ i))
 · rw[extterm,if_neg h,Int.cast_zero];apply sum_eq_zero
   intro i _;apply if_neg;intro w;apply h;omega
/-- Change from the retained half-open K-offset to the actual physical
latitude index.  This uses only finitary linearity, not evenness of K. -/
theorem to_site_order{m:ℕ}(c:Bool)(n:Fin 15)(d:ℤ)(V:Fin m→ℂ):
 (∑i:Fin 250, (cf c n.val i.val:ℂ)*extendWindow V (d-((i.val:ℤ)-125))) =
 ∑j:Fin m,(extterm c n (d-(j.val:ℤ)):ℂ)*V j:=by
 classical
 simp_rw [expand_window,mul_sum]
 rw[sum_comm];apply sum_congr rfl;intro j _
 rw[←recover_k c n,Finset.sum_mul];apply sum_congr rfl;intro i _
 by_cases h:d-((i.val:ℤ)-125)=(j.val:ℤ)
 · rw[if_pos h,if_pos (by omega)]
 · rw[if_neg h,if_neg (by omega),zero_mul,mul_zero]
#print axioms to_site_order
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
