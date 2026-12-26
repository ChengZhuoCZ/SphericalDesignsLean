import SphericalDesigns.PolarPhysicalQuotient
import SphericalDesigns.LatitudeGridCells
namespace SphericalDesigns.Construction.PolarSinc
open Complex Metric Set
open Latitude.Kernel.Characteristic.Wide.PolarGrid
noncomputable section
set_option maxHeartbeats 1500000
def smoothG(L H a:ℝ)(x:ℂ):ℂ:=I*Complex.exp (-3*I*(Real.pi:ℂ)*x/2)*quotient H (1/L:ℝ) (xStar L H (1/L)) ((a:ℂ)*x)
def merPart (s:Bool)(a:ℝ)(x:ℂ):ℂ:=if s then Complex.sin ((a:ℂ)*x/2) else Complex.cos ((a:ℂ)*x/2)
def pairG (s:Bool)(L H a:ℝ)(x:ℂ):ℂ:=
 (if s then 1 else I/2)/Complex.sin ((a:ℂ)/2)*
 (merPart s a x*smoothG L H a (x-1)-merPart s a (x-1)*smoothG L H a x)
lemma sin_exp_upper (z:ℂ):‖Complex.sin z‖≤Real.exp ‖z‖:=by
 unfold Complex.sin;rw[norm_div,norm_mul,Complex.norm_I,mul_one,Complex.norm_ofNat]
 have p:=Complex.norm_exp_le_exp_norm (z*I);have q:=Complex.norm_exp_le_exp_norm (-z*I)
 simp only[norm_mul,Complex.norm_I,mul_one,norm_neg] at p q
 linarith only[p,q,norm_sub_le (Complex.exp (-z*I)) (Complex.exp (z*I))]
lemma polar_phase_bound {x:ℂ}(xi:|x.im|≤1/2):‖Complex.exp (-3*I*(Real.pi:ℂ)*x/2)‖<27:=by
 rw[Complex.norm_exp]
 have er:(-3*I*(Real.pi:ℂ)*x/2).re=3*Real.pi*x.im/2:=by
   simp only[Complex.div_ofNat_re,Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im]
   norm_num <;>ring
 rw[er]
 have k:3*Real.pi*x.im/2≤3:=by
   have p:=mul_le_mul_of_nonneg_left (abs_le.mp xi).2 Real.pi_pos.le
   linarith only[p,Real.pi_lt_four]
 have h:Real.exp 3=(Real.exp 1)^3:=by convert Real.exp_nat_mul 1 3 using 1 <;> norm_num
 rw[←show (3:ℝ)^3=27 by norm_num]
 exact (Real.exp_le_exp.mpr k).trans_lt (h ▸ pow_lt_pow_left₀ (Real.exp_one_lt_d9.trans (by norm_num)) (Real.exp_pos _).le (by decide))
lemma complex_arg {s:ℝ}{x:ℂ}(hs:|s|≤21/20)(hx:‖x-(s:ℂ)‖≤1/2):
 ‖x‖≤31/20 ∧ |x.im|≤1/2:=by
 have h:=norm_add_le (x-(s:ℂ)) (s:ℂ);rw[sub_add_cancel,Complex.norm_real,Real.norm_eq_abs] at h
 have k:=Complex.abs_im_le_norm (x-(s:ℂ));simp only[Complex.sub_im,Complex.ofReal_im,sub_zero] at k
 exact ⟨by linarith,k.trans hx⟩
lemma gcap {L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)(ap:0≤a)(au:a≤106/100){x:ℂ}
 (xn:‖x‖≤31/20)(xi:|x.im|≤1/2):‖smoothG L H a x‖≤378:=by
 have z:‖(a:ℂ)*x‖≤9/5:=by
   rw[norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ap]
   exact (mul_le_mul au xn (norm_nonneg _) (by norm_num)).trans (by norm_num)
 have t:=(actual_physical_disk lo hp hu).1 _ z
 unfold smoothG;rw[norm_mul,norm_mul,Complex.norm_I,one_mul]
 exact (mul_le_mul (polar_phase_bound xi).le t (norm_nonneg _) (by norm_num)).trans (by norm_num)
lemma sc_cap(s:Bool){a:ℝ}(ap:0≤a)(au:a≤106/100){x:ℂ}(xn:‖x‖≤31/20):‖merPart s a x‖<3:=by
 have b:‖(a:ℂ)*x/2‖≤1:=by rw[norm_div,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ap,Complex.norm_ofNat]
                                     ;linarith only[mul_le_mul au xn (norm_nonneg _) (by norm_num)]
 have ex:Real.exp ‖(a:ℂ)*x/2‖<3:=(Real.exp_le_exp.mpr b).trans_lt (Real.exp_one_lt_d9.trans (by norm_num))
 cases s
 · exact (cos_exp_upper _).trans_lt ex
 · exact (sin_exp_upper _).trans_lt ex
theorem true_pair_disk{L H a:ℝ}(lo:950≤L)(hp:7/5≤H)(hu:H≤149/100)
 (ap:0≤a)(au:a≤106/100)(sa:1/2<Real.sin (a/2))(s:Bool){t:ℝ}(tl: -(1/20)≤t)(tu:t≤21/20){x:ℂ}
 (xx:‖x-(t:ℂ)‖≤1/2):‖pairG s L H a x‖≤4536:=by
 have p:=complex_arg (s:=t) (abs_le.mpr ⟨by linarith,tu⟩) xx
 have m:=complex_arg (s:=t-1) (abs_le.mpr ⟨by linarith,by linarith⟩)
   (x:=x-1) (by push_cast;rw[show x-1-((t:ℂ)-1)=x-t by ring]; exact xx)
 have g1:=gcap lo hp hu ap au p.1 p.2;have g2:=gcap lo hp hu ap au m.1 m.2
 have trig1:=sc_cap s ap au p.1;have trig2:=sc_cap s ap au m.1
 have h1:=mul_le_mul trig1.le g2 (norm_nonneg _) (by norm_num)
 have h2:=mul_le_mul trig2.le g1 (norm_nonneg _) (by norm_num)
 have sh:‖Complex.sin ((a:ℂ)/2)‖=Real.sin (a/2):=by
   rw[←Complex.ofReal_ofNat 2,←Complex.ofReal_div,←Complex.ofReal_sin,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (by linarith)]
 have fac:‖((if s then 1 else I/2:ℂ)/Complex.sin ((a:ℂ)/2))‖≤2:=by
   rw[norm_div,sh,div_le_iff₀ (by linarith)];cases s <;> norm_num <;>linarith
 unfold pairG;rw[norm_mul];apply (mul_le_mul fac _ (norm_nonneg _) (by norm_num:0≤(2:ℝ))).trans (by norm_num:2*2268≤(4536:ℝ))
 apply (norm_sub_le _ _).trans;rw[norm_mul,norm_mul];linarith only[h1,h2]
#print axioms true_pair_disk
end
end SphericalDesigns.Construction.PolarSinc
