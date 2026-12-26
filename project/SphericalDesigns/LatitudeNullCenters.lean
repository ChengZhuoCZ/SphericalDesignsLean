import SphericalDesigns.LatitudeNullCells
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open SphereCert.Support BoxFFT Complex Real
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
def nullSep(i:Fin 50)(k:ℤ):Bool:=strict (argBox (k-8) (qratio i/2)) && strict (argBox (k-8) (-(qratio i/2)))
theorem null_true_centers (s:Bool)(i:Fin 50)(k:ℤ)(hk:|k|≤125){z:ℤ×ℤ}
  (sep:nullSep i k=true)(h:bothAround (nullEnclosure s i k) z=true):
  ‖anchorCoeff s (Operator.realRatio i) k-number z‖ ≤ 2/10^12:=by
  simp only[nullSep,Bool.and_eq_true] at sep
  have e:=nullEnclosure_true s i k hk sep.1 sep.2
  simp only[bothAround,Bool.and_eq_true] at h
  have er:=around_re e.1 h.1
  have ei:=around_re e.2 h.2
  have v:=Complex.norm_le_abs_re_add_abs_im (anchorCoeff s (Operator.realRatio i) k-number z)
  change _ ≤ |(anchorCoeff s (Operator.realRatio i) k).re-(z.1:ℝ)/10^12|+
    |(anchorCoeff s (Operator.realRatio i) k).im-(z.2:ℝ)/10^12| at v
  linarith only[v,er,ei]
#print axioms null_true_centers
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
