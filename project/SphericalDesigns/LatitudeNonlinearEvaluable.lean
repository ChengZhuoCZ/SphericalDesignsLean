import SphericalDesigns.LatitudeNonlinearDirect
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 65536
def shortC(k:ℤ)(u:ℚ)(n:ℕ):Box:=fastCauchy (rows k u (n+1)).1 n
lemma shortC_eq(k:ℤ)(u:ℚ)(n:ℕ):shortC k u n=cauchy k u n:=by
 unfold shortC fastCauchy cauchy
 refine sumBox_congr ?_
 intro p hp
 exact congrArg₂ (Numeric.scale Q300) (stored k u (show n-p<n+1 by omega)).1 (stored k u hp).2
def nTerm(s:Bool)(i:Fin 50)(k:ℤ)(n:ℕ):Box:=
 let u:=qratio i/2
 nonlinTerm s i n (shortC k u n) (shortC k (-u) n)
def halfSep(i:Fin 50)(k:ℤ):Bool:=strict (argBox k (qratio i/2)) && strict (argBox k (-(qratio i/2)))
theorem nonlinear_computable (s:Bool)(i:Fin 50)(k:ℤ)(n:ℕ)(hk:|k|≤125)(sep:halfSep i k=true):
 Holds Q300 (nTerm s i k n) (Operator.physCoeff (termF s n i) k):=by
 have pr:=Operator.true_parameters i
 have a0:(0:ℝ)<qratio i:=qratio_real i ▸ pr.1
 have au:(qratio i:ℝ)≤106/100:=qratio_real i ▸ pr.2.1
 have h0:|(qratio i/2:ℚ)|≤2:=by
  have h:|(qratio i:ℝ)/2|≤2:=by rw[abs_of_pos (by positivity)];linarith
  exact_mod_cast h
 simp only[halfSep,Bool.and_eq_true] at sep
 unfold nTerm;apply nonlin_sound
 · rw[shortC_eq];simpa only[Rat.cast_div,Rat.cast_ofNat,qratio_real] using cauchy_ok k (qratio i/2) n hk h0 sep.1
 · rw[shortC_eq];simpa only[Rat.cast_neg,Rat.cast_div,Rat.cast_ofNat,qratio_real] using cauchy_ok k (-(qratio i/2)) n hk (by simpa only[abs_neg] using h0) sep.2
#print axioms nonlinear_computable
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
