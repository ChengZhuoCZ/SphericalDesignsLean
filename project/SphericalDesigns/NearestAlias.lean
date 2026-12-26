import SphericalDesigns.LongitudePolicy
namespace SphericalDesigns.Construction.Staggered
open Finset SphereCert.Support
noncomputable section
def nearest (k:ℤ):ℝ:=if k=0 then 3/5 else if k=1 ∨ k= -1 then -(15/4) else -33*(|(k:ℝ)|-1)^2
theorem nearest_fit(K:ℕ):Fits (classKeys K) nearest:=by
 classical
 let loss:ℤ→ℝ:=fun k=>if k=1∨k= -1 then 15/4 else 33*(|(k:ℝ)|-1)^2
 have n0:=not_outside K 0 (by norm_num)
 have n1:=not_outside K 1 (by norm_num)
 have nm:=not_outside K (-1) (by norm_num)
 have e(i:ℤ)(hi:i∈outside K):i≠1 ∧ i≠ -1:=⟨fun ex=>n1 (ex ▸ hi),fun ex=>nm (ex ▸ hi)⟩
 have eq:(∑i∈outside K,1/loss i)=(∑i∈outside K,tailWeight i)/33:=by
  rw[sum_div];apply sum_congr rfl;intro i hi
  simp only[loss,(e i hi).1,(e i hi).2,or_self,if_false,tailWeight];rw[div_div,mul_comm (33:ℝ)]
 apply fits_of_inverse _ _ loss 0 (by simp[classKeys]) (3/5) (by norm_num) (by norm_num) (by simp[nearest])
 · intro i hi;unfold loss;split
   · norm_num
   · have hn:= (mem_erase.mp hi).1
     have v:= (mem_erase.mp hi).2
     simp only[classKeys,mem_insert] at v
     rcases v with q|q|q|q
     · contradiction
     · rename_i H;exact False.elim (H (Or.inr q))
     · rename_i H;exact False.elim (H (Or.inl q))
     · have b:1 < |(i:ℝ)|:=by rw[←Int.cast_abs];have:=left_near K i q;exact_mod_cast (show (1:ℤ) < |i| by omega)
       exact mul_pos (by norm_num) (sq_pos_of_pos (sub_pos.mpr b))
 · intro i hi;have hn: i≠0:=(mem_erase.mp hi).1;unfold nearest loss
   rw[if_neg hn];split <;>simp
 · have sb:=outer_count K;have ss:=residue_tail_bound K
   have u:(∑i∈(classKeys K).erase 0,1/loss i)=2/(15/4)+(∑i∈outside K,1/loss i):=by
    simp[classKeys,loss,n0,n1,nm,sum_insert] <;>ring
   rw[u,eq,sb];linarith only [ss]
#print axioms nearest_fit
end
end SphericalDesigns.Construction.Staggered
