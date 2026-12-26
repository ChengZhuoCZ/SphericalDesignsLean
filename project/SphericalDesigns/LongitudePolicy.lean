import SphericalDesigns.LongitudeCosts
namespace SphericalDesigns.Construction.Staggered
open Finset
noncomputable section
theorem fits_of_inverse {I:Type*}[DecidableEq I](s:Finset I)(w pen:I→ℝ)(p:I)(hp:p∈s)(b:ℝ)(bp:0<b)(bt:b<1)
 (own:w p≤b)(positive:∀i∈s.erase p,0<pen i)(loss:∀i∈s.erase p,w i≤ -pen i)
 (budget:b/(1-b)*(∑i∈s.erase p,1/pen i)≤1):Fits s w:=by
 let f i:=(1-b)/b*pen i
 have op:0<1-b:=sub_pos.mpr bt
 apply Fits.cost p hp b f bp bt own
 · intro i hi;exact mul_pos (div_pos op bp) (positive i hi)
 · change ∑i∈s.erase p,1/f i≤1
   rw[mul_sum] at budget
   apply le_trans _ budget;apply le_of_eq;apply sum_congr rfl;intro i hi;unfold f
   field_simp[op.ne',bp.ne',(positive i hi).ne']
 · intro i hi;unfold f
   have e:-(b/(1-b))*((1-b)/b*pen i)= -pen i:=by field_simp <;>ring
   rw[e];exact loss i hi
def classKeys(K:ℕ):Finset ℤ:=insert 0 (insert (-1) (insert 1 (outside K)))
def largest (b c n:ℝ)(w:ℤ)(k:ℤ):ℝ:=
 if k=w then b else if k=0 ∨ k= -1 then -c else if k=1 then -n else -n*(|(k:ℝ)|-1)^2
lemma left_near (K:ℕ)(i:ℤ)(hi:i∈outside K):2≤|i|:=by
 rcases (mem_union.mp hi) with a|a <;>obtain ⟨z,hz,rfl⟩:=mem_image.mp a
 · rw[abs_of_nonneg (by omega)];omega
 · rw[abs_neg,abs_of_nonneg (by omega)];omega
lemma not_outside(K:ℕ)(i:ℤ)(h:|i|<2):i∉outside K:=by
 intro e;have :=left_near K i e;omega
/-- The normalized signed bound for either paired half-sum. It is valid
with either primary representative (0 or -1), even at the q/2 tie. -/
theorem two_prices (K:ℕ){b c n:ℝ}(h:Good b c n)(pos:ℤ)(hp:pos=0∨pos= -1):
 Fits (classKeys K) (largest b c n pos):=by
 classical
 let p:ℤ→ℝ:=fun k=> if k=0∨k= -1 then c else if k=1 then n else n*(|(k:ℝ)|-1)^2
 have inside:pos∈classKeys K:=by rcases hp with e|e <;>subst pos <;>simp[classKeys]
 have ppos(i:ℤ)(hi:i∈outside K):1 < |(i:ℝ)|:=by
   rw[←Int.cast_abs];have :=left_near K i hi;exact_mod_cast (show (1:ℤ) < |i| by omega)
 have n0:=not_outside K 0 (by norm_num)
 have n1:=not_outside K 1 (by norm_num)
 have nm:=not_outside K (-1) (by norm_num)
 have tail:(∑i∈outside K,1/p i)=(∑i∈outside K,tailWeight i)/n:=by
   rw[sum_div];apply sum_congr rfl;intro i hi
   have lo:=left_near K i hi
   have e:i≠0 ∧ i≠ -1 ∧ i≠1:=⟨fun h=>n0 (h ▸ hi),fun h=>nm (h ▸ hi),fun h=>n1 (h ▸ hi)⟩
   simp only[p,or_self,or_false,e.1,e.2.1,e.2.2,if_false,tailWeight];rw[div_div,mul_comm n]
 have hb:((∑i∈outside K,tailWeight i)/n)≤10/3/n:=by
   apply div_le_div_of_nonneg_right _ h.lp.le;rw[outer_count];linarith[SphereCert.Support.residue_tail_bound K]
 apply fits_of_inverse _ _ p pos inside b h.bp h.bt (by simp[largest])
 · intro i hi;unfold p;split
   · exact h.sp
   · split
     · exact h.lp
     · have hh:= (mem_erase.mp hi).2
       simp only[classKeys,mem_insert] at hh
       rcases hh with e|e|e|e
       · simp_all
       · simp_all
       · simp_all
       · exact mul_pos h.lp (sq_pos_of_pos (sub_pos.mpr (ppos i e)))
 · intro i hi;have ne: i≠pos:=(mem_erase.mp hi).1
   simp only[largest,p,ne,if_false];split <;>try rfl
   split <;>try rfl
   rw[neg_mul]
 · have formula:(∑i∈(classKeys K).erase pos,1/p i)=1/c+1/n+ (∑i∈outside K,1/p i):=by
     rcases hp with e|e <;>subst pos <;>
      simp[classKeys,p,n0,n1,nm,sum_insert,add_assoc]
   rw[formula,tail]
   have z:=mul_le_mul_of_nonneg_left (add_le_add_left hb (1/c+1/n)) (div_nonneg h.bp.le (sub_nonneg.mpr h.bt.le))
   apply z.trans;convert h.feasible using 1 <;>ring
#print axioms two_prices
end
end SphericalDesigns.Construction.Staggered
