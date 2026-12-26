import SphericalDesigns.LatitudeMassRows
import SphericalDesigns.LatitudeGridCells
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
/-- High-precision enclosure for a full Fourier phase at a rational multiple of π.
Only the half angle is evaluated by Taylor, so the input may have |t|≤2. -/
def halfPiBox (t:ℚ):Box:=
 if t=0 then Numeric.ident Q300 else
 let x:=mulOut Q300 piWide (ratCell Q300 (|t|/2))
 let f:=trigScan Q300 x 110
 let si:=padOne f.2.1
 ⟨padOne f.2.2,if t<0 then negB si else si⟩
def thetaPhase(x:ℝ):ℂ:=(Real.cos x:ℂ)+(Real.sin x:ℂ)*I
lemma thetaPhase_exp(x:ℝ):thetaPhase x=Complex.exp ((x:ℂ)*I):=by
 rw[Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin];rfl
lemma halfPi_valid(t:ℚ)(ht:|t|≤2):Holds Q300 (halfPiBox t) (thetaPhase (π*t/2)):=by
 by_cases h0:t=0
 · subst t;simpa [halfPiBox,thetaPhase] using Numeric.ident_ok Q300
 have ra:|(t:ℝ)|≤2:=by exact_mod_cast ht
 have pp:0<π*|(t:ℝ)|/2:=by have hh : 0 < |(t:ℝ)| :=abs_pos.mpr (by exact_mod_cast h0);positivity
 have ub:π*|(t:ℝ)|/2≤4:=by have w:=mul_le_mul_of_nonneg_left ra pi_pos.le;linarith[pi_lt_four]
 let xx:=mulOut Q300 piWide (ratCell Q300 (|t|/2))
 have xok:xx.Holds Q300 (π*|(t:ℝ)|/2):=by
  have z:=mulOut_sound (by decide:0<(Q300:ℤ)) piWide_ok (ratCell_sound Q300 (|t|/2))
  simpa only [Rat.cast_div,Rat.cast_abs,Rat.cast_ofNat,mul_div_assoc] using z
 have tr:=verifiedTrig (n:=110) (b:=Q300) (by decide) xok pp ub (by decide +kernel)
 simp only[halfPiBox,if_neg h0,Holds,thetaPhase,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,mul_one,sub_zero,add_zero,zero_add,trigScan_eq]
 change _ ∧ _
 by_cases neg:t<0
 · rw[if_pos neg];have neg':(t:ℝ)<0:=by exact_mod_cast neg
   rw[abs_of_neg neg',mul_neg,neg_div,Real.sin_neg,Real.cos_neg] at tr
   exact ⟨tr.2,by simpa only[neg_neg] using negB_sound tr.1⟩
 · rw[if_neg neg];have pos':0≤(t:ℝ):=by exact_mod_cast (le_of_not_gt neg)
   rw[abs_of_nonneg pos'] at tr
   exact ⟨tr.2,tr.1⟩
def wholePi(t:ℚ):Box:=let z:=halfPiBox t;mulB Q300 z z
theorem wholePi_valid(t:ℚ)(ht:|t|≤2):Holds Q300 (wholePi t) (thetaPhase (π*(t:ℝ))):=by
 have e:=hmul (by decide:0<(Q300:ℤ)) (halfPi_valid t ht) (halfPi_valid t ht)
 simpa only[wholePi,thetaPhase_exp,←Complex.exp_add,show (((π*(t:ℝ)/2:ℝ):ℂ)*I+((π*(t:ℝ)/2:ℝ):ℂ)*I)=((π*(t:ℝ):ℝ):ℂ)*I by push_cast;ring] using e
lemma thetaPhase_re(x:ℝ):(thetaPhase x).re=Real.cos x:=by simp only[thetaPhase,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,mul_one,sub_zero,add_zero,zero_add]
lemma thetaPhase_im(x:ℝ):(thetaPhase x).im=Real.sin x:=by simp only[thetaPhase,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,mul_one,sub_zero,add_zero,zero_add]
lemma rationalPhase_ok(t:ℚ)(ht:|t|≤2):Holds Q300 (phase300 t) (thetaPhase (t:ℝ)):=by
 simpa only[W,thetaPhase_exp,Complex.ofReal_one,mul_one] using phase300_ok t ht
#print axioms wholePi_valid
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
