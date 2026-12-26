import SpinShell.North
namespace SphericalDesigns.Mask.Tail
open SphereCert.SpinShell Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 850000
def touched{N:ℕ}(i:Fin (N+3)) : Finset (Fin (N+1)):=univ.filter (fun k=>k.val≤ i.val ∧ i.val≤k.val+2)
lemma touched_iff{N:ℕ}(i:Fin (N+3))(k:Fin (N+1)):k∈touched i ↔ k.val≤ i.val ∧ i.val≤k.val+2:=by simp[touched]
lemma three{N:ℕ}(i:Fin (N+3)):(touched i).card≤3:=by
 have small:(touched i).card≤(range 3).card:=by
  apply card_le_card_of_injOn (fun k:Fin (N+1)=>i.val-k.val)
  · intro k h;obtain ⟨l,r⟩:=(touched_iff i k).mp h;apply mem_range.mpr;change i.val-k.val<3;omega
  · intro a ha b hb e
    obtain ⟨la,ra⟩:=(touched_iff i a).mp ha;obtain ⟨lb,rb⟩:=(touched_iff i b).mp hb
    apply Fin.ext;change i.val-a.val=i.val-b.val at e;omega
 simpa only[card_range] using small
theorem pick_local{N:ℕ}(b:Fin (N+1)→Band)(f:Fin (N+1)→ℝ)(i:Fin (N+3)):
 advance b f i=advance b (fun k=>if k∈touched i then f k else 0) i:=by
 unfold advance;congr 1
 apply sum_congr rfl;intro k _
 by_cases h:k∈touched i
 · simp only[if_pos h]
 · have n:=mt (touched_iff i k).mpr h
   have n0:i≠p0 k:=by intro e;subst i;simp[p0] at n
   have n1:i≠p1 k:=by intro e;subst i;simp[p1] at n
   have n2:i≠p2 k:=by intro e;subst i;simp[p2] at n
   simp only[spreadMat,spread,if_neg n0,if_neg n1,if_neg n2,zero_add,zero_mul]
theorem band_sup{N:ℕ}(b:Fin (N+1)→Band)(contract:∀f,∑ i,(advance b f i)^2≤∑k,(f k)^2)
 (f:Fin (N+1)→ℝ)(i:Fin (N+3)){A:ℝ}(ap:0≤A)(bound:∀k∈touched i,(f k)^2≤A):
 (advance b f i)^2≤3*A:=by
 let q:=fun k=>if k∈touched i then f k else 0
 have sub (k:Fin (N+1)):(q k)^2=if k∈touched i then (f k)^2 else 0:=by dsimp[q];split <;>simp
 have z:∑k,(q k)^2≤(touched i).card*A:=by
  simp_rw[sub];rw[←sum_filter]
  simp only[filter_mem_eq_inter,univ_inter]
  simpa using sum_le_sum bound
 rw[pick_local b f i]
 calc
  (advance b q i)^2≤∑j,(advance b q j)^2:=single_le_sum (fun j _=>sq_nonneg _) (mem_univ i)
  _≤_:=contract q
  _≤_:=z
  _≤3*A:=mul_le_mul_of_nonneg_right (by exact_mod_cast three i) ap
#print axioms band_sup
end
end SphericalDesigns.Mask.Tail
