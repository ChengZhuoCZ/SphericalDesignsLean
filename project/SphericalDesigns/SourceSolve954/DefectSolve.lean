import SphericalDesigns.SourceSolve954.DefectDefs
import SphericalDesigns.SourceSolve954.Approx
import SphericalDesigns.SourceSolve954.PBounds
import SphericalDesigns.PolarFFT954.WideCoefficients
import SphericalDesigns.PolarFFT954.RawFar
import SphericalDesigns.PolarProfileTail
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Full BoxFFT BoxFFT.Polar954FFT PolarSinc
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 20000
lemma fullCoef (s:Bool)(k:ℤ)(hr:2*|k|≤1009):
 ‖Operator.sourcePeriod (defectCoeff s) 1009 k-polarCenter s k‖≤121/10^10:=by
 have er:=genuine_profile s (by norm_num:950≤(954:ℝ)) alpha954params.2.1 alpha954params.2.2.1
     alpha954params.1.le alpha954params.2.2.2.1 alpha954params.2.2.2.2 1009 k (by decide) hr
 apply (thru _ (defectCoeff s k) _).trans
 exact (add_le_add er.1 (whole_sample s k (by omega)).le).trans (by norm_num)
lemma center_word (s:Bool)(k:ℤ):
 (polarCenter s k).re=((Packed.word (rawFinal s) (Mass954.signedBin k)).1:ℝ)/(16*10^12):=by
 unfold polarCenter Packed.approx;rw[show layers s 10=rawFinal s by cases s <;>rfl]
 rw[Complex.mul_re];simp;ring
lemma boundedAway (s:Bool){k:ℤ}(hr:2*|k|≤1009)(h:125≤|k|):
 |(polarCenter s k).re|≤111/(16*10^12):=by
 rw[center_word,abs_div,abs_of_pos (by norm_num:0<(16:ℝ)*10^12)]
 apply div_le_div_of_nonneg_right _ (by norm_num)
 have rangeK:125≤(Mass954.signedBin k).val ∧ (Mass954.signedBin k).val≤899:=by
  change 125≤(k%1024).toNat ∧ (k%1024).toNat≤899
  by_cases good:0≤k
  · rw[abs_of_nonneg good] at hr h
    have m:k%1024=k:=Int.emod_eq_of_lt good (by omega)
    rw[m];omega
  · rw[abs_of_neg (by omega: k<0)] at hr h
    have m:k%1024=k+1024:=by
     omega
    rw[m];omega
 have z:=far_word (j:=(Mass954.signedBin k).val) rangeK.1 rangeK.2 s
 exact_mod_cast z
private theorem word_join:∀i:I250,Pin[i.val]! = (Packed.word (rawFinal (block i)) (Mass954.signedBin (-(i.val%125:ℕ)-1))).1:=by decide +kernel
theorem defect_rhs:‖wrappedDefect-northExtend (rhs Pin)‖≤122/10^10:=by
 apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr;intro i
 have z:=fullCoef (sector i) (negbin i) (neg_range i)
 rcases i with i|i
 · change |(1:ℝ)*(Operator.sourcePeriod _ 1009 _).re - rhs Pin i|≤_;rw[one_mul]
   rw[show rhs Pin i=(polarCenter (block i) (negbin (.inl i))).re by
    rw[north_neg,center_word];unfold rhs;rw[word_join]]
   exact (Complex.abs_re_le_norm _).trans (z.trans (by norm_num))
 · change |sgn (.inr i)*(Operator.sourcePeriod _ 1009 _).re-0|≤_;rw[sub_zero,abs_mul,abs_sgn,one_mul]
   have a:=boundedAway (sector (.inr i)) (neg_range _) (remote_big i)
   have w:=abs_sub_le (Operator.sourcePeriod (defectCoeff (sector (.inr i))) 1009 (negbin (.inr i))).re (polarCenter (sector (.inr i)) (negbin (.inr i))).re 0
   simp only[sub_zero] at w;apply w.trans
   exact (add_le_add ((Complex.abs_re_le_norm _).trans z) a).trans (by norm_num)
theorem true_defect_solve:∃u:Node→ℝ,trueOperator 4 u=wrappedDefect ∧ ‖u-northExtend (sol Pv)‖≤83/10^9:=by
 obtain ⟨u,hu,e⟩:=source_verified Presidual_final defect_rhs Ppeak
 exact ⟨u,hu,e.trans (by norm_num)⟩
#print axioms true_defect_solve
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
