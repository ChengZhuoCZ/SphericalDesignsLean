import SphericalDesigns.LatitudeTraceRows
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 131072
theorem traceTerm_centers(s:Bool)(i:Fin 50)(k:ℤ)(n:Fin 15)(P M:TraceTable)(wp wm:ZBox)
 (ep:wp=reciprocal Q300 (argBox k (qratio i/2)))(em:wm=reciprocal Q300 (argBox k (-(qratio i/2))))
 (ip:initPass P k (qratio i/2)=true)(im:initPass M k (-(qratio i/2))=true)
 (tp:∀l:Fin 14,transPass P wp l.val=true)(tm:∀l:Fin 14,transPass M wm l.val=true)
 (hk:|k|≤125)(sep:halfSep i k=true){z:ℤ×ℤ}
 (h:bothAround (nonlinTerm s i n.val (traceC P n.val) (traceC M n.val)) z=true):
 ‖Operator.physCoeff (termF s n.val i) k-number z‖≤2/10^12:=by
 have pr:=Operator.true_parameters i
 have h0:|(qratio i/2:ℚ)|≤2:=by
  have h:|(qratio i:ℝ)/2|≤2:=by rw[qratio_real,abs_of_pos (by linarith only[pr.1])];linarith only[pr.2.1]
  exact_mod_cast h
 simp only[halfSep,Bool.and_eq_true] at sep
 have px:=traceC_true P k (qratio i/2) wp ep n.val ip (fun l hl=>tp ⟨l,by omega⟩) hk h0 sep.1
 have mx:=traceC_true M k (-(qratio i/2)) wm em n.val im (fun l hl=>tm ⟨l,by omega⟩) hk (by simpa only[abs_neg] using h0) sep.2
 simp only[Rat.cast_div,Rat.cast_ofNat,qratio_real,Rat.cast_neg] at px mx
 have nn:=nonlin_sound s i n.val k px mx
 simp only[bothAround,Bool.and_eq_true] at h
 have er:=around_re nn.1 h.1;have ei:=around_re nn.2 h.2
 have b:=Complex.norm_le_abs_re_add_abs_im (Operator.physCoeff (termF s n.val i) k-number z)
 change _≤|(Operator.physCoeff (termF s n.val i) k).re-(z.1:ℝ)/10^12|+
    |(Operator.physCoeff (termF s n.val i) k).im-(z.2:ℝ)/10^12| at b
 linarith only[b,er,ei]
#print axioms traceTerm_centers
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
