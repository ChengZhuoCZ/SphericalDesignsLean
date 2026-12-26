import SphericalDesigns.LatitudeSingleAlias
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1200000
def sourcePeriod (c:ℤ→ℂ)(p r:ℤ):ℂ:=∑'k:ℤ, if p∣k-r then c k else 0
theorem source_alias_bound{c:ℤ→ℂ}{M:ℝ}(decay:∀k:ℤ,k≠0→‖c k‖≤M/|(k:ℝ)|^12)
 (p r:ℤ)(hp:0<p)(J:ℕ)(jp:0<J)(gap:(J:ℤ)+|r|<p):
 ‖sourcePeriod c p r-c r‖≤2*M/(11*(J:ℝ)^11):=by
 classical
 have absC:=absolute decay
 have posM:0≤M:=by simpa using (norm_nonneg _).trans (decay 1 (by decide))
 let f:ℤ→ℂ:=fun k=>if p∣k-r then c k else 0
 have ma(k:ℤ):‖f k‖≤‖c k‖:=by unfold f;split <;>simp[norm_nonneg]
 have sumf:=Summable.of_nonneg_of_le (fun k=>norm_nonneg (f k)) ma absC
 have hass:HasSum (fun k:ℤ=>if p∣k-r ∧ k≠r then c k else 0) (sourcePeriod c p r-c r):=by
   apply (sumf.of_norm.hasSum.sub (hasSum_ite_eq r (c r))).congr_fun;intro k
   by_cases n:k=r
   · subst k;simp[f]
   · by_cases d:p∣k-r <;> simp [f,n,d]
 have mj(k:ℤ):‖(if p∣k-r ∧ k≠r then c k else 0:ℂ)‖≤far c J k:=by
   split
   · rename_i h
     have ne:k-r≠0:=sub_ne_zero.mpr h.2
     have dv:p ∣ |k-r|:=(dvd_abs _ _).mpr h.1
     have u:=Int.le_of_dvd (abs_pos.mpr ne) dv
     have v:=abs_sub_le k 0 r
     simp only[sub_zero,zero_sub,abs_neg] at v
     have q:(J:ℤ) < |k| :=by omega
     rw[far,if_pos q]
   · unfold far;split <;>simp[norm_nonneg]
 have farB:=far_sum absC J jp posM decay
 have summ:=Summable.of_nonneg_of_le (fun k=>norm_nonneg _) mj farB.1
 rw[←hass.tsum_eq]
 exact (norm_tsum_le_tsum_norm summ).trans ((summ.tsum_le_tsum mj farB.1).trans farB.2)
#print axioms source_alias_bound
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
