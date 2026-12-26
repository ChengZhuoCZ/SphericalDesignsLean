import SphericalDesigns.LatitudePackedAverages
import SphericalDesigns.LatitudePhysicalMassCells
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 65536
set_option exponentiation.threshold 1024
def assess(i:Fin 50)(k:ℤ)(s:Bool):Box:=
 let a:=qratio i
 total s i (fastAverage k a) (if k=0 then resonant else fastAverage k 0) (fastAverage k (-a))
def separations (i:Fin 50)(k:ℤ):Bool:=
 strict (argBox k (qratio i)) && (k==0 || strict (argBox k 0)) && strict (argBox k (-qratio i))
theorem assess_true(i:Fin 50)(k:ℤ)(s:Bool)(hk:|k|≤125)(sep:separations i k=true):
 ∃u:ℂ,Holds Q300 (assess i k s) u ∧ ‖Operator.physCoeff (massActual s i) k-u‖≤24/10^24:=by
 simp only[separations,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at sep
 have h:|(qratio i:ℚ)|≤2:=by
  have g:=Operator.true_parameters i
  have :|(qratio i:ℝ)|≤2:=by rw[qratio_real,abs_of_pos g.1];linarith only[g.2.1]
  exact_mod_cast this
 apply physical_box
 · simpa only[qratio_real] using fastAverage_ok k (qratio i) hk h sep.1.1
 · split_ifs with h0
   · subst k;exact resonant_ok
   · simpa only[Rat.cast_zero] using fastAverage_ok k 0 hk (by decide) (sep.1.2.resolve_left h0)
 · simpa only[Rat.cast_neg,qratio_real] using fastAverage_ok k (-qratio i) hk (by simpa only[abs_neg] using h) sep.2
def checksAround(z:ZBox)(x:ℤ):Bool:=decide ((Q300:ℤ)*(x-1)≤10^12*z.lo ∧ 10^12*z.hi≤(Q300:ℤ)*(x+1))
lemma around_re{z:ZBox}{x:ℤ}{y:ℝ}(h:z.Holds Q300 y)(good:checksAround z x=true):
 |y-(x:ℝ)/10^12|≤1/10^12:=by
 have b:=of_decide_eq_true good
 have hl:(Q300:ℝ)*((x:ℝ)-1)≤10^12*(z.lo:ℝ):=by exact_mod_cast b.1
 have hu:(10:ℝ)^12*(z.hi:ℝ)≤(Q300:ℝ)*((x:ℝ)+1):=by exact_mod_cast b.2
 have d:(0:ℝ)<Q300:=by exact_mod_cast (by decide:0<Q300)
 have hl':(z.lo:ℝ)≤(Q300:ℝ)*y:=by simpa only[Int.cast_natCast] using h.1
 have hu':(Q300:ℝ)*y≤z.hi:=by simpa only[Int.cast_natCast] using h.2
 have p:(Q300:ℝ)*((x:ℝ)-1)≤(Q300:ℝ)*(10^12*y):=by nlinarith only[hl,mul_le_mul_of_nonneg_left hl' (by norm_num:0≤(10:ℝ)^12)]
 have t:(Q300:ℝ)*(10^12*y)≤(Q300:ℝ)*((x:ℝ)+1):=by nlinarith only[hu,mul_le_mul_of_nonneg_left hu' (by norm_num:0≤(10:ℝ)^12)]
 have p':=(le_of_mul_le_mul_left p d);have t':=(le_of_mul_le_mul_left t d)
 apply abs_le.mpr;constructor <;>linarith only[p',t']
def bothAround(b:Box)(z:ℤ×ℤ):Bool:=checksAround b.re z.1 && checksAround b.im z.2
def number(z:ℤ×ℤ):ℂ:=⟨(z.1:ℝ)/10^12,(z.2:ℝ)/10^12⟩
theorem true_direct(i:Fin 50)(k:ℤ)(s:Bool)(z:ℤ×ℤ)(hk:|k|≤125)(sep:separations i k=true)
 (check:bothAround (assess i k s) z=true):
 ‖Operator.physCoeff (massActual s i) k-number z‖<21/10^13:=by
 obtain ⟨u,hu,cut⟩:=assess_true i k s hk sep
 simp only[bothAround,Bool.and_eq_true] at check
 have r:=around_re hu.1 check.1;have v:=around_re hu.2 check.2
 have n:=Complex.norm_le_abs_re_add_abs_im (u-number z)
 simp only[Complex.sub_re,Complex.sub_im,number] at n
 have tri:=dist_triangle (Operator.physCoeff (massActual s i) k) u (number z)
 simp only[dist_eq_norm] at tri
 change ‖u-number z‖≤|u.re-(z.1:ℝ)/10^12|+|u.im-(z.2:ℝ)/10^12| at n
 linarith only[tri,n,r,v,cut]
#print axioms true_direct
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
