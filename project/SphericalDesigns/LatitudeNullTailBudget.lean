import SphericalDesigns.LatitudeNullPhysicalTail
import SphericalDesigns.LatitudeSamplingTruncation
import SphericalDesigns.LatitudeOperatorSampling
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1100000
def omitted (s:Bool)(i:Fin 50)(k:ℤ):ℂ:=
 if 125≤|k| then anchorCoeff s (Operator.realRatio i) k else 0
lemma omitted_decay (s:Bool)(i:Fin 50)(k:ℤ):‖omitted s i k‖≤tailConst / |(k:ℝ)|^12:=by
 unfold omitted;split
 · rename_i hk;exact compact_tail s i hk
 · norm_num [tailConst];positivity
/-- Entire two-sided discarded tail (including −125 when not needed) in the
actual continuous anchor coordinates. No FFT tail must be added to exact
integrals. Safe also for the manuscript's asymmetric retained set. -/
theorem total_omitted (s:Bool)(i:Fin 50):
 Summable (fun k:ℤ=>‖omitted s i k‖) ∧ (∑' k:ℤ,‖omitted s i k‖)<343/10^9:=by
 have hs:=Operator.absolute (fun k _=>omitted_decay s i k)
 have a:=far_sum hs 124 (by decide) (show 0≤tailConst by norm_num[tailConst]) (fun k _=>omitted_decay s i k)
 have eq:far (omitted s i) 124=(fun k:ℤ=>‖omitted s i k‖):=by
  funext k;by_cases h:125≤|k|
  · rw[far,if_pos (show ((124:ℕ):ℤ) < |k| by omega)]
  · simp[far,omitted,h,show ¬((124:ℕ):ℤ) < |k| by omega]
 rw[eq] at a;exact ⟨hs,a.2.trans_lt (by norm_num[tailConst])⟩
lemma arbitrary_fold_budget (s:Bool)(i:Fin 50)(p:ℤ→ℝ){B:ℝ}(hB:0≤B)
 (hp:∀k,|p k|≤B):‖∑'k:ℤ,(p k:ℂ)*omitted s i k‖≤343/10^9*B:=by
 let f:=fun k:ℤ => (p k:ℂ)*omitted s i k
 have v:=total_omitted s i
 have mj(k:ℤ):‖f k‖≤‖omitted s i k‖*B:=by
  dsimp[f];rw[norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_comm]
  exact mul_le_mul_of_nonneg_left (hp k) (norm_nonneg _)
 have su:=Summable.of_nonneg_of_le (fun k=>norm_nonneg (f k)) mj (v.1.mul_right B)
 exact (norm_tsum_le_tsum_norm su).trans ((su.tsum_le_tsum mj (v.1.mul_right B)).trans (by rw[tsum_mul_right];exact mul_le_mul_of_nonneg_right v.2.le hB))
#print axioms total_omitted
#print axioms arbitrary_fold_budget
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
