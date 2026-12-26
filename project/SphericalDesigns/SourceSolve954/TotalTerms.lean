import SphericalDesigns.SourceSolve954.ActualTermAction
import SphericalDesigns.LatitudeConvolutionRemainder
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset BoxFFT Wide
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 65536
def chargeQ(n:Fin 15):ℚ :=
 (2*(Beta.Mhat (n.val+1))/(11*124^11)+250*(2/10^12))*(Beta.Bhat (n.val+1)/(n.val+1).factorial)
theorem tally : (∑n:Fin 15,chargeQ n)<207642/10^9:=by decide +kernel
theorem actual_low_budget(c:Bool)(x:Fin 15→ℤ→ℂ)
 (hx:∀n k,‖x n k‖≤(Beta.Bhat (n.val+1):ℝ)/(n.val+1).factorial):
 ‖(∑n:Fin 15,∑'k:ℤ,termKernel c n k*x n k)-
   ∑n:Fin 15,∑k∈retained 125,tabTerm c n k*x n k‖<207642/10^9:=by
 rw[←sum_sub_distrib];apply lt_of_le_of_lt ((norm_sum_le _ _).trans (sum_le_sum (fun n _=>actual_term_action c n (x n) (hx n))))
 have t:= (Rat.cast_lt (K:=ℝ)).mpr tally
 push_cast [chargeQ] at t;exact t
/-- Physical Fourier convention is +2πilx for synthesis, so an input
which was summed using the coefficients c(-k) must be reflected explicitly
when applying the all-orders analytic tail theorem. -/
lemma true_phys(c:Bool)(n:Fin 15)(k:ℤ):
 termKernel c n k=actualCoefficient c n.val (Operator.realRatio 4) (-k):=by
 unfold termKernel Operator.physCoeff termF
 rw[←funext (base_ident c n.val (Operator.realRatio 4)),Operator.glued_coeff (at_chain c n.val _),←source_piece_coefficient]
theorem all_orders_error(c:Bool)(x:ℕ→ℤ→ℂ)
 (hx:∀b,1≤b→∀k,‖x b k‖≤(Beta.Bhat b:ℝ)/b.factorial):
 ‖((∑n:Fin 15,∑'k:ℤ,termKernel c n k*x (n.val+1) k)+
    totalConvolution c (Operator.realRatio 4) (fun b k=>x b (-k)))-
   ∑n:Fin 15,∑k∈retained 125,tabTerm c n k*x (n.val+1) k‖<208042/10^9:=by
 have ⟨ap,au,dd,_⟩:=Operator.true_parameters 4
 have th:=(complete_tail c ap.le au dd (fun b k=>x b (-k)) (fun b hb k=>hx b (by omega) (-k))).2
 have lo:=actual_low_budget c (fun n=>x (n.val+1)) (fun n k=>hx _ (by omega) k)
 rw[add_sub_right_comm];exact (norm_add_le ..).trans_lt ((add_lt_add lo th).trans_le (by norm_num))
#print axioms all_orders_error
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
