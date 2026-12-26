import SphericalDesigns.LatitudeNonlinearDirect
import SphericalDesigns.LatitudeResidueTail
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset BoxFFT SphereCert.Support
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
/-- Standard signed Fourier convention; do not swap the retained endpoint -125
for +125 when applying a column translated in the physical direction. -/
def termKernel (s:Bool)(n:Fin 15):ℤ→ℂ:=Operator.physCoeff (termF s n.val 4)
lemma term_decays(s:Bool)(n:Fin 15)(k:ℤ)(h:k≠0):
 ‖termKernel s n k‖≤(Beta.Mhat (n.val+1):ℝ)/|(k:ℝ)|^12:=by
 obtain ⟨ap,au,dd,_,_,_⟩:=Operator.true_parameters 4
 unfold termKernel Operator.physCoeff termF
 rw[←funext (base_ident s n.val (Operator.realRatio 4)),Operator.glued_coeff (at_chain s n.val _),←source_piece_coefficient]
 simpa only[Int.cast_neg,abs_neg] using ((physical_bounds s n.val ap.le au dd (-k)).2 (neg_ne_zero.mpr h))
/-- Quantifies over all real or complex input profiles, including the
orientation-sensitive physical mass, motions, and translated exterior rows. -/
theorem finite_term_action(c:Bool)(n:Fin 15)(F:ℤ→ℂ)(x:ℤ→ℂ){B η:ℝ}
 (hx:∀k,‖x k‖≤B)(close:∀k∈retained 125,‖F k-termKernel c n k‖≤η):
 ‖(∑'k:ℤ,termKernel c n k*x k)-∑k∈retained 125,F k*x k‖≤
 (2*(Beta.Mhat (n.val+1):ℝ)/(11*124^11)+250*η)*B:=by
 have de:=term_decays c n
 have su:=Operator.absolute de
 have bp:0≤B:=(norm_nonneg _).trans (hx 0)
 have mp:0≤(Beta.Mhat (n.val+1):ℝ):=by simpa using (norm_nonneg _).trans (de 1 (by decide))
 have ff:=far_sum su 124 (by decide) mp de
 have cut:∀k:ℤ,k∉retained 125→(124:ℤ) < |k|:=by
  intro k h;by_contra! z;have b:=abs_le.mp z;exact h (mem_Ico.mpr ⟨by omega,by omega⟩)
 have bound:(∑k∈retained 125,‖F k-termKernel c n k‖)≤250*η:=by
  apply (sum_le_sum close).trans_eq
  rw[sum_const,show (retained 125).card=250 by decide,nsmul_eq_mul] <;> norm_num
 exact (truncate_general (retained 125) 124 cut hx su ff.1).trans
  (mul_le_mul_of_nonneg_right (add_le_add ff.2 bound) bp)
#print axioms finite_term_action
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
