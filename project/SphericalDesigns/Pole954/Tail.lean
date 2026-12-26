import SphericalDesigns.Pole954.Geometry
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
open Real Finset EndpointMatrix
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 12000
def cut(r c:Bool)(k:ℤ):ℝ:=if k∈retained 125 then 0 else cm r c k
def cap(r c:Bool)(k:ℤ):ℝ:=|cut r c k|
theorem tail_summable(r c:Bool):Summable (cap r c) ∧ (∑'k:ℤ,cap r c k)≤21/100000000:=by
 have dec(k:ℤ)(n:k≠0):‖genuine r c k‖≤120000000000000000/|(k:ℝ)|^12:=by
  unfold genuine Operator.physCoeff
  have d:=Operator.genuine_decay r c (4:Fin 50) (-k) (neg_ne_zero.mpr n)
  simp only[Int.cast_neg,abs_neg] at d
  exact d.trans (div_le_div_of_nonneg_right Operator.crudeM (by positivity))
 obtain ⟨su,bo⟩:=far_sum (Operator.absolute dec) 124 (by decide) (by norm_num) dec
 have major(k:ℤ):cap r c k≤far (genuine r c) 124 k:=by
  unfold cap cut;split
  · rw[abs_zero];unfold far;split <;> positivity
  · rename_i hk
    have h:(124:ℤ) < |k|:=by by_contra! v;have b:=abs_le.mp v;exact hk (mem_Ico.mpr ⟨by omega,by omega⟩)
    rw[far,if_pos (show ((124:ℕ):ℤ)< |k| by exact h)];exact Complex.abs_re_le_norm _
 have summ:Summable (cap r c):=Summable.of_nonneg_of_le (fun k=>abs_nonneg (cut r c k)) major su
 exact ⟨summ,(summ.tsum_le_tsum major su).trans (bo.trans (by norm_num))⟩
def part(i j:Ext)(k:ℤ):ℝ:=if hits i j k then sgn i*sgn j*cut (sector i) (sector j) k else 0
def forgotten :Matrix Ext Ext ℝ:=fun i j=>∑'k:ℤ,part i j k
lemma pos_part(i j:Ext)(k:ℤ):|part i j k|=if hits i j k then cap (sector i) (sector j) k else 0:=by
 unfold part cap;split <;> simp[abs_mul,abs_sgn]
lemma summ_part(i j:Ext):Summable (fun k=>|part i j k|):=by
 apply Summable.of_nonneg_of_le (fun k=>abs_nonneg _) _ (tail_summable (sector i) (sector j)).1
 intro k;rw[pos_part];split <;> first | rfl | exact abs_nonneg _
lemma sector_total(i:Ext)(c:Bool)(k:ℤ):
 (∑j:Ext,if sector j=c then |part i j k| else 0)≤cap (sector i) c k:=by
 classical
 by_cases h:∃j:Ext,sector j=c ∧ hits i j k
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
theorem full_tail : ‖op forgotten‖≤42/100000000:=by
 classical
 apply from_rows _ (by norm_num);intro i
 have z (k:ℤ):(∑j:Ext,|part i j k|)≤cap (sector i) true k+cap (sector i) false k:=calc
  _ = (∑j:Ext,if sector j=true then |part i j k| else 0)+(∑j:Ext,if sector j=false then |part i j k| else 0):=by
   rw[←sum_add_distrib];apply sum_congr rfl;intro j _;cases h:sector j <;> simp only[ite_true,ite_false,Bool.true_eq_false,Bool.false_eq_true,add_zero,zero_add]
  _ ≤ _:=add_le_add (sector_total i true k) (sector_total i false k)
 have dt:=hasSum_sum (s:=(univ:Finset Ext)) (fun j _=>(summ_part i j).hasSum)
 have t:=tail_summable (sector i) true
 have f:=tail_summable (sector i) false
 calc
  ∑j:Ext,|forgotten i j| ≤ ∑j:Ext,∑'k:ℤ,|part i j k|:=by
   apply sum_le_sum;intro j _;simpa only[forgotten,Real.norm_eq_abs] using
    norm_tsum_le_tsum_norm (show Summable (fun k=>‖part i j k‖) from summ_part i j)
  _ = ∑'k:ℤ,∑j:Ext,|part i j k|:=dt.tsum_eq.symm
  _ ≤ ∑'k:ℤ,(cap (sector i) true k+cap (sector i) false k):=dt.summable.tsum_le_tsum z (t.1.add f.1)
  _ ≤ _:=by rw[t.1.tsum_add f.1];linarith [t.2,f.2]
#print axioms full_tail
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Pole
