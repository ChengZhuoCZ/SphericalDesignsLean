import SphericalDesigns.LatitudeParamFourier
namespace SphericalDesigns.Construction.BoxFFT.Param
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1200000
/-- One set of five fixed derivative spectra works on every nested sub-box:
the local evaluator must keep the signed parameter, instead of summing the
absolute derivative spectra over the entire global interval. -/
theorem portable_bank {ι:Type*}[Fintype ι](s:Bool)(c δ ξ:ℝ)(t:ι→ℝ)(w:ι→ℂ)
 (pd:0≤δ)(pe:|ξ|≤1)(bt:∀j,w j≠0→|t j|≤55/100):
 ‖waveSum s (c+ξ*δ) t w-∑k∈range 5,(ξ:ℂ)^k*block s k c δ t w‖ ≤
  (∑j,‖w j‖)*(((55/100)*δ)^5/120):=by
 have base:‖waveSum s (c+ξ*δ) t w-projectedTerms s 4 c (ξ*δ) t w‖≤
   (∑j,‖w j‖)*(((55/100)*δ)^5/120):=by
  unfold waveSum projectedTerms;rw[←Finset.sum_sub_distrib,Finset.sum_mul]
  apply (norm_sum_le _ _).trans;apply Finset.sum_le_sum;intro j _
  by_cases hz:w j=0
  · simp[hz]
  rw[←mul_sub,norm_mul,←Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  exact manuscript_fifth s c (t j) (ξ*δ) δ (bt j hz) (by rw[abs_mul,abs_of_nonneg pd];simpa using mul_le_mul_of_nonneg_right pe pd)
 rw[←distributed s 4 c δ ξ t w]
 exact base
def horner5 (v:ℕ→ℂ)(e:ℂ):ℂ:=v 0+e*(v 1+e*(v 2+e*(v 3+e*v 4)))
theorem horner_exact (v:ℕ→ℂ)(e:ℂ):horner5 v e=∑k∈range 5,e^k*v k:=by
 simp only[Finset.sum_range_succ,Finset.sum_range_zero,zero_add];unfold horner5;ring
theorem portable_horner {ι:Type*}[Fintype ι](s:Bool)(c δ ξ:ℝ)(t:ι→ℝ)(w:ι→ℂ)
 (pd:0≤δ)(pe:|ξ|≤1)(bt:∀j,w j≠0→|t j|≤55/100):
 ‖waveSum s (c+ξ*δ) t w-horner5 (fun k=>block s k c δ t w) (ξ:ℂ)‖ ≤
  (∑j,‖w j‖)*(((55/100)*δ)^5/120):=by
 rw[horner_exact];exact portable_bank s c δ ξ t w pd pe bt
end
end SphericalDesigns.Construction.BoxFFT.Param
