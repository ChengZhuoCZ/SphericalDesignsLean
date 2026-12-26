import SphericalDesigns.HyperbolicLegendre
import SphericalDesigns.ImaginaryLongitude
namespace SphericalDesigns.Polar
open Real
noncomputable section
def width(θ a:ℝ):ℝ:=|sin θ| *(a-a⁻¹)/2
lemma elliptic_arg(θ:ℝ){a:ℝ}(pa:0<a):
 evalArg θ (a^2)=1+2*(width θ a)^2:=by
 unfold evalArg width
 rw[div_pow,mul_pow,sq_abs,show cos θ^2=1-sin θ^2 by linarith only[sin_sq_add_cos_sq θ]]
 field_simp [pa.ne'] <;>ring
lemma outside_bound(l:ℕ){x s:ℝ}(s0:0≤s)(x0:1≤x)(xcap:x≤cosh s):
 rawWave 0 l x≤exp s^l:=by
 have upper:cosh s≤exp s:=by rw[←cosh_add_sinh];linarith only[sinh_nonneg_iff.mpr s0]
 have ident:2*cosh s*exp s=exp s^2+1:=by rw[cosh_eq,exp_neg];field_simp <;>ring
 apply (outer_legendre_bound l x0 (exp_pos s) (xcap.trans upper) _).2
 exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left xcap (by norm_num)) (exp_pos s).le).trans_eq ident
/-- The actual normalized Q(l,m), from the original Rodrigues definition,
has rigorous ellipse decay; no bound on an unvalidated surrogate is used. -/
theorem harmonic_ellipse{n m:ℕ}(hm:m<n+1)(θ:ℝ){a:ℝ}(a1:1≤a):
 (actualWave (m+1) (n-m) (sin θ) (cos θ))^2 * (a^2)^(m+1)
     ≤(2*((n+1:ℕ):ℝ)+1)*(exp (2*width θ a))^(n+1):=by
 have ap:0<a:=lt_of_lt_of_le zero_lt_one a1
 have non:0≤width θ a:=by unfold width;exact div_nonneg (mul_nonneg (abs_nonneg _) (sub_nonneg.mpr ((inv_le_one_of_one_le₀ a1).trans a1))) (by norm_num)
 have xc:1+2*(width θ a)^2≤cosh (2*width θ a):=by
   rw[cosh_two_mul];nlinarith only[cosh_sq_sub_sinh_sq (width θ a),
    pow_le_pow_left₀ non (self_le_sinh_iff.mpr non) 2]
 have b:=positive_mode_bound hm θ (a^2) (sq_pos_of_pos ap)
 have h:=outside_bound (n+1) (show 0≤2*width θ a by positivity)
   (show 1≤evalArg θ (a^2) by rw[elliptic_arg θ ap];linarith only[sq_nonneg (width θ a)])
   (by simpa only[elliptic_arg θ ap] using xc)
 have comp:=mul_le_mul_of_nonneg_left (b.trans h) (show 0≤2*((n+1:ℕ):ℝ)+1 by positivity)
 have id:(n+1)-(m+1)=n-m:=by omega
 have sq:=normalizedWeight (l:=n+1) (m:=m+1) (by omega)
 rw[id] at sq
 simp only[actualWave,mul_pow,sq,show m+1+(n-m)=n+1 by omega,bareMer,mul_pow] at *
 linarith only[comp]
#print axioms harmonic_ellipse
end
end SphericalDesigns.Polar
