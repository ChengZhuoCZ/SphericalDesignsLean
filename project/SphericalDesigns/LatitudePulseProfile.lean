import SphericalDesigns.LatitudeNullTailBudget
import SphericalDesigns.LatitudeResidueTail
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
open Real Complex Finset Operator
noncomputable section
set_option maxHeartbeats 1500000
/-- In the pulse only the high coefficients have a stated decay estimate. A
periodization on the real source is unchanged by cropping those near zero,
provided one restores the selected residue itself. -/
lemma strip_low (s:Bool)(i:Fin 50)(p r:ℤ)(pp:1000≤p)(rr:2*|r|≤p):
 sourcePeriod (anchorCoeff s (Operator.realRatio i)) p r - anchorCoeff s (Operator.realRatio i) r =
 sourcePeriod (omitted s i) p r-omitted s i r:=by
 let c:=anchorCoeff s (Operator.realRatio i)
 have diff(k:ℤ)(hd:p∣k-r)(ne:k≠r):125≤|k|:=by
   have p0:=Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr ne)) ((dvd_abs _ _).mpr hd)
   have v:=abs_sub_le k 0 r;simp only[sub_zero,zero_sub,abs_neg] at v;omega
 let f:ℤ→ℂ:=fun k=>if p∣k-r then omitted s i k else 0
 have sf:Summable f:=Summable.of_norm (Summable.of_nonneg_of_le (fun _=>norm_nonneg _) (fun k=>by
   change ‖if p∣k-r then omitted s i k else 0‖≤‖omitted s i k‖;split <;> simp[norm_nonneg]) (total_omitted s i).1)
 have hs:=sf.hasSum.add (hasSum_ite_eq r (c r-omitted s i r))
 have z:HasSum (fun k:ℤ=>if p∣k-r then c k else 0) ((∑'k:ℤ,f k)+(c r-omitted s i r)):=by
   apply hs.congr_fun;intro k;by_cases n:k=r
   · subst k;simp[f]
   · by_cases dk:p∣k-r
     · simp [f,n,dk,omitted,diff k dk n,c]
     · simp[f,n,dk]
 change (∑'k:ℤ,if p∣k-r then c k else 0)-c r=(∑'k:ℤ,f k)-omitted s i r
 rw[z.tsum_eq];abel
theorem true_pulse_profile(s:Bool)(i:Fin 50)(p r:ℤ)(pp:1000≤p)(rr:2*|r|≤p):
 let c:=anchorCoeff s (Operator.realRatio i)
 ‖sourcePeriod c p r-c r‖≤8/10^14 ∧ (125≤|r|→‖sourcePeriod c p r‖≤14/10^9):=by
 intro c
 have e:=source_alias_bound (fun k _=>omitted_decay s i k) p r (by omega) 499 (by decide) (by omega)
 have h:‖sourcePeriod c p r-c r‖≤8/10^14:=by change ‖sourcePeriod (anchorCoeff s (Operator.realRatio i)) p r-_‖≤_;rw[strip_low s i p r pp rr];exact e.trans (by norm_num[tailConst])
 refine ⟨h,?_⟩;intro hr
 have absr:(125:ℝ) ≤ |(r:ℝ)|:=by exact_mod_cast hr
 have hh:‖c r‖≤tailConst/125^12:=(compact_tail s i hr).trans
    (div_le_div_of_nonneg_left (by norm_num[tailConst]) (by norm_num) (pow_le_pow_left₀ (by norm_num) absr 12))
 exact (norm_le_norm_sub_add ..).trans ((add_le_add h hh).trans (by norm_num[tailConst]))
#print axioms true_pulse_profile
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
