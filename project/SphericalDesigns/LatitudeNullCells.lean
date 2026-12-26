import SphericalDesigns.LatitudeNullPulse
import SphericalDesigns.LatitudeAnchorSeeds
import SphericalDesigns.LatitudeDirectMassCheck
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Set MeasureTheory SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
def winScale:ℚ:= -24 / ((162249360:ℚ)*100^11*(1/20)^24)
lemma wscale:(winScale:ℝ)= -24/pulseNorm:=by norm_num[winScale,pulseNorm,C0,D]
def pulseBase(k:ℤ)(u:ℚ):ZBox:=mulOut Q300 (ratCell Q300 winScale) (mulOut Q300 (reciprocal Q300 (argBox k u)) (seed300 k u).2)
lemma pulseBase_true(k:ℤ)(u:ℚ)(hk:|k|≤133)(hu:|u|≤2)(sep:strict (argBox k u)):
 Holds Q300 (realBox (pulseBase k u)) (pulseFT (ν k u)):=by
 have qq:0<Q300:=by decide
 have x:=arg_ok k u;have nz:=nz_of_box qq x sep
 have b:=(two_seeds_133 k u hk hu).2;have inv:=reciprocal_ok qq (of_decide_eq_true sep) x
 have sc:=realBox_ok (mulOut_sound (by decide:0<(Q300:ℤ)) (ratCell_sound Q300 winScale) (mulOut_sound (by decide) inv b))
 rw[pulse_from_first nz,first_real,br1,first_real,Complex.ofReal_re,wscale] at *
 convert sc using 1;push_cast;ring
def pulsePair(s:Bool)(b c:ZBox):Box:=if s then realBox (divPos (plusB b c) 2) else realBox (plusB c (negB b))
lemma pulsePair_ok{k:ℤ}{a:ℝ}{b c:ZBox}
 (p:Holds Q300 (realBox b) (pulseFT (ν (k-8) (a/2))))(m:Holds Q300 (realBox c) (pulseFT (ν (k-8) (-(a/2)))))(s:Bool):
 Holds Q300 (pulsePair s b c) (anchorCoeff s a k):=by
 rw[actual_anchor]
 cases s
 · exact Numeric.hminus m p
 · exact Numeric.hdiv (d:=2) (by decide) (hadd p m)
def nullEnclosure(s:Bool)(i:Fin 50)(k:ℤ):Box:=pulsePair s (pulseBase (k-8) (qratio i/2)) (pulseBase (k-8) (-(qratio i/2)))
theorem nullEnclosure_true(s:Bool)(i:Fin 50)(k:ℤ)(hk:|k|≤125)(ep:strict (argBox (k-8) (qratio i/2)))(em:strict (argBox (k-8) (-(qratio i/2)))):
 Holds Q300 (nullEnclosure s i k) (anchorCoeff s (Operator.realRatio i) k):=by
 have pr:=Operator.true_parameters i
 have h:|(qratio i/2:ℚ)|≤2:=by
  have h:|(qratio i:ℝ)/2|≤2:=by rw[qratio_real,abs_of_pos (by linarith only[pr.1])];linarith only[pr.2.1]
  exact_mod_cast h
 have hk1:|k-8|≤133:=by rw[abs_le] at hk ⊢;omega
 have p:=pulseBase_true (k-8) (qratio i/2) hk1 h ep
 have m:=pulseBase_true (k-8) (-(qratio i/2)) hk1 (by simpa only[abs_neg] using h) em
 simp only[Rat.cast_div,Rat.cast_ofNat,qratio_real,Rat.cast_neg] at p m
 exact pulsePair_ok p m s
#print axioms nullEnclosure_true
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
