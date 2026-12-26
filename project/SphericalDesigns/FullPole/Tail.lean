import SphericalDesigns.FullPole.Geometry
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
open Real Finset EndpointMatrix
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 12000
variable (z:Fin 50) {g:ℕ}
def actualCoef(r c:Bool)(k:ℤ):ℂ:=Operator.physCoeff (exteriorActual r c (Operator.realRatio z)) k
def realCoef(r c:Bool)(k:ℤ):ℝ:=(actualCoef z r c k).re
def cut(r c:Bool)(k:ℤ):ℝ:=if k∈retained 125 then 0 else realCoef z r c k
def cap(r c:Bool)(k:ℤ):ℝ:=|cut z r c k|
theorem tail_summable(r c:Bool):Summable (cap z r c) ∧ (∑'k:ℤ,cap z r c k)≤21/100000000:=by
 have dec(k:ℤ)(n:k≠0):‖actualCoef z r c k‖≤120000000000000000/|(k:ℝ)|^12:=by
  unfold actualCoef Operator.physCoeff
  have d:=Operator.genuine_decay r c z (-k) (neg_ne_zero.mpr n)
  simp only[Int.cast_neg,abs_neg] at d
  exact d.trans (div_le_div_of_nonneg_right Operator.crudeM (by positivity))
 obtain ⟨su,bo⟩:=far_sum (Operator.absolute dec) 124 (by decide) (by norm_num) dec
 have major(k:ℤ):cap z r c k≤far (actualCoef z r c) 124 k:=by
  unfold cap cut;split
  · rw[abs_zero];unfold far;split <;> positivity
  · rename_i hk
    have h:(124:ℤ) < |k|:=by by_contra! v;have b:=abs_le.mp v;exact hk (mem_Ico.mpr ⟨by omega,by omega⟩)
    rw[far,if_pos (show ((124:ℕ):ℤ)< |k| by exact h)];exact Complex.abs_re_le_norm _
 have summ:Summable (cap z r c):=Summable.of_nonneg_of_le (fun k=>abs_nonneg (cut z r c k)) major su
 exact ⟨summ,(summ.tsum_le_tsum major su).trans (bo.trans (by norm_num))⟩
def part(i j:Ext g)(k:ℤ):ℝ:=if hits i j k then sgn i*sgn j*cut z (sector i) (sector j) k else 0
def forgotten :Matrix (Ext g) (Ext g) ℝ:=fun i j=>∑'k:ℤ,part z i j k
lemma pos_part(i j:Ext g)(k:ℤ):|part z i j k|=if hits i j k then cap z (sector i) (sector j) k else 0:=by
 unfold part cap;split <;> simp[abs_mul,abs_sgn]
lemma summ_part(i j:Ext g):Summable (fun k=>|part z i j k|):=by
 apply Summable.of_nonneg_of_le (fun k=>abs_nonneg _) _ (tail_summable z (sector i) (sector j)).1
 intro k;rw[pos_part];split <;> first | rfl | exact abs_nonneg _
lemma sector_total(i:Ext g)(c:Bool)(k:ℤ):
 (∑j:Ext g,if sector j=c then |part z i j k| else 0)≤cap z (sector i) c k:=by
 classical
 by_cases h:∃j:Ext g,sector j=c ∧ hits i j k
 · obtain ⟨j,hc,hj⟩:=h
   rw[sum_eq_single j]
   · simp[hc,pos_part,hj]
   · intro x _ nx
     by_cases q:sector x=c
     · have nh:¬hits i x k:=fun v=>nx (hits_unique i x j k (q.trans hc.symm) v hj)
       simp[q,pos_part,nh]
     · simp[q]
   · simp
 · rw[sum_eq_zero];exact abs_nonneg _
   intro j _;by_cases q:sector j=c
   · have v:¬hits i j k:=fun v=>h ⟨j,q,v⟩
     simp[q,pos_part,v]
   · simp[q]
theorem full_tail : ‖op (forgotten (g:=g) z)‖≤42/100000000:=by
 classical
 apply from_rows _ (by norm_num);intro i
 have bound (k:ℤ):(∑j:Ext g,|part z i j k|)≤cap z (sector i) true k+cap z (sector i) false k:=calc
  _ = (∑j:Ext g,if sector j=true then |part z i j k| else 0)+(∑j:Ext g,if sector j=false then |part z i j k| else 0):=by
   rw[←sum_add_distrib];apply sum_congr rfl;intro j _;cases h:sector j <;> simp only[ite_true,ite_false,Bool.true_eq_false,Bool.false_eq_true,add_zero,zero_add]
  _ ≤ _:=add_le_add (sector_total z i true k) (sector_total z i false k)
 have dt:=hasSum_sum (s:=(univ:Finset (Ext g))) (fun j _=>(summ_part z i j).hasSum)
 have t:=tail_summable z (sector i) true
 have f:=tail_summable z (sector i) false
 calc
  ∑j:Ext g,|forgotten z i j| ≤ ∑j:Ext g,∑'k:ℤ,|part z i j k|:=by
   apply sum_le_sum;intro j _;simpa only[forgotten,Real.norm_eq_abs] using
    norm_tsum_le_tsum_norm (show Summable (fun k=>‖part z i j k‖) from summ_part z i j)
  _ = ∑'k:ℤ,∑j:Ext g,|part z i j k|:=dt.tsum_eq.symm
  _ ≤ ∑'k:ℤ,(cap z (sector i) true k+cap z (sector i) false k):=dt.summable.tsum_le_tsum bound (t.1.add f.1)
  _ ≤ _:=by rw[t.1.tsum_add f.1];linarith [t.2,f.2]
#print axioms full_tail
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
