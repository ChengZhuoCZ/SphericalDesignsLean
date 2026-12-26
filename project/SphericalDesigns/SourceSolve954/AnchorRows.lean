import SphericalDesigns.SourceSolve954.AllRows
import SphericalDesigns.SourceSolve954.NullDiag
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full Wide
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 20000
def baseA (c:Bool)(r:Fin 505):ℝ:=
 if h:r.val≤125 then (number (Null954.aggregate ⟨r.val+125,by omega⟩ (!c))).re else 0
def anchorWord (c:Bool)(r:Fin 505):ℝ:=baseA c r+
 ((totalWord r c true Av+totalWord r c false Av:ℤ):ℝ)/(2^48*10^12)
def anchorActual (c:Bool)(r:Fin 505)(u:Node→ℝ):ℝ:=
 (Operator.sourcePeriod (taggedPulse c) 1009 r).re+(body c r u).re
lemma zero_source_sector(c:Bool)(r:Fin 505):
 |(Operator.sourcePeriod (taggedPulse c) 1009 r).re-baseA c r|≤14/10^9:=by
 have bd:2*|(r.val:ℤ)|≤1009:=by rw[abs_of_nonneg (by positivity)];omega
 have q:=Pulse.true_pulse_profile (!c) 4 1009 (r.val:ℤ) (by decide) bd
 unfold baseA;split
 · rename_i h
   have t:=Null954.all_real ⟨r.val+125,by omega⟩ (!c)
   change ‖anchorCoeff (!c) (Operator.realRatio 4) (((r.val+125:ℕ):ℤ)-125) - _‖≤_ at t
   rw[show ((r.val+125:ℕ):ℤ)-125=(r.val:ℤ) by omega] at t
   apply (abs_sub_le _ (taggedPulse c r).re _).trans
   exact (add_le_add ((Complex.abs_re_le_norm _).trans q.1) ((Complex.abs_re_le_norm _).trans t)).trans (by norm_num)
 · rename_i h;rw[sub_zero]
   exact (Complex.abs_re_le_norm _).trans (q.2 (by rw[abs_of_nonneg (by positivity)];omega))
theorem anchored_profile {u:Node→ℝ}(e:‖u-northExtend (sol Av)‖≤67/10^9)(c:Bool)(r:Fin 505):
 |anchorActual c r u-anchorWord c r|≤45/10^8:=by
 have nr:= (north_norm_bound (sol Av)).trans Apeak
 have be:‖body c r u-approximateBody c r (sol Av)‖≤435/10^9:=(body_error c (r.val:ℤ) u (sol Av) e nr).trans (by norm_num)
 have v:=finite_source_rows (r:=(r.val:ℤ)) (by positivity) (by omega) c Av
 rw[v] at be
 have er:|(body c r u).re-((totalWord r c true Av+totalWord r c false Av:ℤ):ℝ)/(2^48*10^12)|≤435/10^9:=by
  have q:(((totalWord r c true Av+totalWord r c false Av:ℤ):ℂ)/(2^48*10^12)).re=((totalWord r c true Av+totalWord r c false Av:ℤ):ℝ)/(2^48*10^12):=by
   push_cast;norm_num[Complex.div_re,Complex.mul_re]
  rw[←q];exact (Complex.abs_re_le_norm _).trans be
 unfold anchorActual anchorWord
 rw[show ∀a b c d:ℝ,a+b-(c+d)=(a-c)+(b-d) by intro a b c d;ring]
 exact (abs_add_le ..).trans ((add_le_add (zero_source_sector c r) er).trans (by norm_num))
theorem anchor_away {u:Node→ℝ}(e:‖u-northExtend (sol Av)‖≤67/10^9)(c:Bool)(r:Fin 505)(far:249≤r.val):
 |anchorActual c r u|≤45/10^8:=by
 have b:=away_zero (r:=(r.val:ℤ)) (by omega) (by omega) c Av
 rw[finite_source_rows (by positivity) (by omega)] at b
 have q:((totalWord r c true Av+totalWord r c false Av:ℤ):ℝ)=0:=by
  have n:(totalWord r c true Av+totalWord r c false Av:ℤ)=0:=by
   have e:= (div_eq_zero_iff.mp b).resolve_right (by norm_num);exact_mod_cast e
  exact_mod_cast n
 simpa only[anchorWord,baseA,dif_neg (show ¬r.val≤125 by omega),q,zero_div,zero_add,sub_zero] using anchored_profile e c r
#print axioms anchored_profile
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
