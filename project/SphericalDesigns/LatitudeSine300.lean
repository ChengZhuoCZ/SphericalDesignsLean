import SphericalDesigns.LatitudeBetaJetNumbers
import SphericalDesigns.LatitudeTCellsRec
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 640000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
def phase300(v:ℚ):Box:=
 if v=0 then Numeric.ident Q300 else
 let f:=trigScan Q300 (ratCell Q300 |v|) 110
 let si:=padOne f.2.1
 ⟨padOne f.2.2,if v<0 then negB si else si⟩
theorem phase300_ok(v:ℚ)(hv:|v|≤2):
 Holds Q300 (phase300 v) (W (v:ℝ) 1):=by
 by_cases nz:v=0
 · subst v;simpa [phase300,W] using Numeric.ident_ok Q300
 have ha:|((v:ℝ))|≤2:=by exact_mod_cast hv
 have rr:(ratCell Q300 |v|).Holds Q300 |(v:ℝ)|:=by simpa only[Rat.cast_abs] using ratCell_sound Q300 |v|
 have f:=verifiedTrig (n:=110) (b:=Q300) (by decide) rr (abs_pos.mpr (by exact_mod_cast nz)) (ha.trans (by norm_num)) (by decide +kernel)
 have eq:W (v:ℝ) 1=(Real.cos (v:ℝ):ℂ)+((Real.sin (v:ℝ):ℂ))*I:=by unfold W;rw[Complex.ofReal_one,mul_one,Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin]
 rw[eq];simp only[Holds,phase300,if_neg nz,trigScan_eq,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,mul_one,sub_zero,add_zero,zero_add]
 by_cases hn:v<0
 · have p:(v:ℝ)<0:=by exact_mod_cast hn
   rw[if_pos hn];rw[abs_of_neg p,Real.cos_neg,Real.sin_neg] at f
   exact ⟨f.2,by simpa only[neg_neg] using negB_sound f.1⟩
 · have p:0≤(v:ℝ):=by exact_mod_cast le_of_not_gt hn
   rw[if_neg hn];simpa only[abs_of_nonneg p] using And.intro f.2 f.1
theorem phase_shift(k:ℤ)(u:ℚ)(hv:|u|≤2):Holds Q300 (phase300 u) (W (ν k u) 1):=by rw[periodic_amplitude];exact phase300_ok _ hv
#print axioms phase_shift
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
