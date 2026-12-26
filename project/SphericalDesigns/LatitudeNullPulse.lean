import SphericalDesigns.LatitudePhysicalMix
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Set MeasureTheory
noncomputable section
set_option maxHeartbeats 1100000
/-- Compact real null direction of the two polar anchor equations.  The
positive frequency offset is eight; the physical integral uses the minus sign. -/
def window(x:ℝ):ℝ:=(1-(x/D)^2)^12
def pulseNorm:ℝ:=C0*D^24
lemma pulseNorm_pos:0<pulseNorm:=by unfold pulseNorm C0 D;norm_num
def pulseFT(s:ℝ):ℂ:=∫x in -D..D,(window x:ℂ)*W s x
lemma point_window(s x:ℝ):
 (pulseNorm:ℂ)*((window x:ℂ)*W s x)=bint 2 s x+(D:ℂ)^2*bint 0 s x:=by
 unfold bint P pulseNorm dens window;simp only[sub_zero,pow_zero,one_mul];push_cast
 have h:(D:ℂ)≠0:=Complex.ofReal_ne_zero.mpr dpos.ne'
 field_simp
 ring_nf;simp only[Complex.I_sq];ring
theorem window_moment(s:ℝ):
 (pulseNorm:ℂ)*pulseFT s=Bjet 2 s+(D:ℂ)^2*Bjet 0 s:=by
 unfold pulseFT Bjet;rw[←intervalIntegral.integral_const_mul,←intervalIntegral.integral_const_mul,
    ←intervalIntegral.integral_add (bc 2 s|>.intervalIntegrable ..) ((continuous_const.mul (bc 0 s)).intervalIntegrable ..)]
 apply intervalIntegral.integral_congr;intro x _;exact point_window s x
theorem pulse_from_first{s:ℝ}(nz:s≠0):
 pulseFT s=(-24:ℂ)*Bjet 1 s/((s:ℂ)*(pulseNorm:ℂ)):=by
 have e:=beta_ode s;have f:=window_moment s
 apply (eq_div_iff (mul_ne_zero (Complex.ofReal_ne_zero.mpr nz) (Complex.ofReal_ne_zero.mpr pulseNorm_pos.ne'))).mpr
 linear_combination (norm:=ring) (s:ℂ)*f+e
def rawPulse (s:Bool)(a x:ℝ):ℂ:=
 (window x:ℂ)*W (2*π*8) x * (if s then (Real.cos (a/2*x):ℂ) else -2*I*(Real.sin (a/2*x):ℂ))
def anchorCoeff(s:Bool)(a:ℝ)(k:ℤ):ℂ:=∫x in -D..D,rawPulse s a x*phase (-k) x
lemma w_pair(p q x:ℝ):W p x*W q x=W (p+q) x:=by unfold W;rw[←Complex.exp_add];congr 1;push_cast;ring
lemma pulse_at(s:Bool)(a:ℝ)(k:ℤ)(x:ℝ):
 let P:=(window x:ℂ)*W (ν (k-8) (a/2)) x;let M:=(window x:ℂ)*W (ν (k-8) (-(a/2))) x
 rawPulse s a x*phase (-k) x=if s then (P+M)/2 else M-P:=by
 have id(v:ℝ):W (2*π*8) x*W v x*phase (-k) x=W (ν (k-8) v) x:=by
  rw[w_pair,merged_freq];congr 1;unfold ν;push_cast;ring
 have eqc:=texp false (a/2) x;have eqs:=texp true (a/2) x
 simp only[trigFn,quarter,Bool.false_eq_true,ite_false,ite_true] at eqc eqs
 unfold rawPulse
 cases s
 · simp only[Bool.false_eq_true,ite_false];rw[eqs,←id,←id]
   ring_nf;simp only[I_sq];ring
 · simp only[ite_true];rw[eqc,←id,←id];ring
theorem actual_anchor(s:Bool)(a:ℝ)(k:ℤ):
 let p:=pulseFT (ν (k-8) (a/2));let m:=pulseFT (ν (k-8) (-(a/2)))
 anchorCoeff s a k=if s then (p+m)/2 else m-p:=by
 let f(v x:ℝ):ℂ:=(window x:ℂ)*W (ν (k-8) v) x
 have cont(v:ℝ):Continuous (f v):=by unfold f window W;fun_prop
 unfold anchorCoeff
 cases s
 · simp only[pulse_at,Bool.false_eq_true,ite_false];exact intervalIntegral.integral_sub ((cont _).intervalIntegrable ..) ((cont _).intervalIntegrable ..)
 · simp only[pulse_at,ite_true,div_eq_mul_inv,intervalIntegral.integral_mul_const];rw[intervalIntegral.integral_add ((cont _).intervalIntegrable ..) ((cont _).intervalIntegrable ..)];rfl
#print axioms actual_anchor
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
