import SphericalDesigns.LatitudePulseProfile
import SphericalDesigns.LatitudeNullAction
import SphericalDesigns.LatitudeResidueRead
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
open Complex Real Set
noncomputable section
set_option maxHeartbeats 600000
lemma raw_edge(s:Bool)(a:ℝ):rawPulse s a (-D)=0 ∧ rawPulse s a D=0:=by
 simp [rawPulse,window,neg_div,div_self dpos.ne',D]
lemma compact_cont(s:Bool)(a:ℝ):Continuous (compactPulse s a):=by
 let t(x:ℝ):=max (-D) (min D x)
 have eq(x:ℝ):compactPulse s a x=rawPulse s a (t x):=by
   have E:=raw_edge s a
   by_cases l:x≤ -D
   · have u:x≤D:=by linarith[dpos]
     rw[compactPulse,if_neg (fun e=>not_lt.mpr l e.1),show t x= -D by unfold t;rw[min_eq_right u,max_eq_left l],E.1]
   by_cases h:x≤D
   · rw[compactPulse,if_pos ⟨lt_of_not_ge l,h⟩,show t x=x by unfold t;rw[min_eq_right h,max_eq_right (le_of_lt (lt_of_not_ge l))]]
   · have p:D≤x:=le_of_lt (lt_of_not_ge h)
     rw[compactPulse,if_neg (fun e=>h e.2),show t x=D by unfold t;rw[min_eq_left p,max_eq_right (by linarith[dpos])],E.2]
 rw[funext eq];cases s <;>unfold rawPulse window W t <;>simp only[ite_true,Bool.false_eq_true,ite_false] <;>fun_prop
def periodicInput(s:Bool)(a x:ℝ):ℂ:=compactPulse s a x+compactPulse s a (x-1)
lemma input_cont(s:Bool)(a:ℝ):Continuous (periodicInput s a):=
 (compact_cont s a).add ((compact_cont s a).comp (continuous_id.sub continuous_const))
lemma smoothword(s:Bool)(a:ℝ){x:ℝ}(xx:x∈Icc (-(1/2):ℝ) (1/2)):
 Operator.blendF (periodicInput s a) x=compactPulse s a x:=by
 have l:x-1∉Ioc (-D) D:=by intro v;have lo:=v.1;norm_num[D] at lo;linarith only[xx.2,lo]
 have h:x+1∉Ioc (-D) D:=by intro v;have hi:=v.2;norm_num[D] at hi;linarith only[xx.1,hi]
 unfold Operator.blendF periodicInput
 rw[add_sub_cancel_right,show compactPulse s a (x-1)=0 by simp[compactPulse,l],
    show compactPulse s a (x+1)=0 by simp[compactPulse,h]]
 push_cast;ring
lemma true_coeff(s:Bool)(a:ℝ)(k:ℤ):
 Operator.physCoeff (periodicInput s a) k=anchorCoeff s a k:=by
 rw[←actual_compact]
 apply intervalIntegral.integral_congr;intro x hx
 rw[uIcc_of_le (by norm_num:-(1/2:ℝ)≤1/2)] at hx
 exact congrArg (·*phase (-k) x) (smoothword s a hx)
lemma anchor_l1(s:Bool)(i:Fin 50):Summable (fun k:ℤ=>‖anchorCoeff s (Operator.realRatio i) k‖):=by
 apply (total_omitted s i).1.congr_cofinite
 filter_upwards [(Finset.Icc (-124:ℤ) 124).eventually_cofinite_notMem] with k h
 simp only[Finset.mem_Icc] at h
 have a:125≤|k|:=by
  by_cases z:k<0
  · rw[abs_of_neg z];omega
  · rw[abs_of_nonneg (by omega)];omega
 simp only[omitted,if_pos a]
/-- The TRUE infinite series of the compact anchor, at each actual cosine
frequency. This verifies the physical output; no truncation and no endpoint
continuity assumption are hidden in the null-mode calculation. -/
theorem compact_series(s:Bool)(i:Fin 50){x:ℝ}(xx:x∈Icc (-(1/2):ℝ) (1/2)):
 HasSum (fun k:ℤ=>anchorCoeff s (Operator.realRatio i) k*phase k x)
  (compactPulse s (Operator.realRatio i) x):=by
 have a:Summable (fun k:ℤ=>‖Operator.physCoeff (periodicInput s (Operator.realRatio i)) k‖):=by
   simp_rw[true_coeff];exact anchor_l1 s i
 have g:=Operator.symbol_series _ (input_cont s (Operator.realRatio i)) a xx
 simpa only[true_coeff,smoothword _ _ xx] using g
#print axioms compact_series
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
