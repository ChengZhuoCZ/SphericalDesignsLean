import SphericalDesigns.LatitudeParameterDerivative
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex
noncomputable section
set_option maxHeartbeats 1600000
def gradChar(n:ℕ)(y:ℝ)(k:ℤ)(v:ℝ):ℂ:=
 iteratedDeriv n (fun ω=>W ω (-y)*(tchar (ν k ω)*bchar (ν k ω))) v
def hm(n:ℕ)(u y w v:ℝ)(z:ℂ):ℂ:=(u:ℂ)^n*z*W v (y-w)
def trigPhysical (s:Bool)(n:ℕ)(a y w:ℝ)(k:ℤ):ℂ:=
 hm n a y w (a/2) (quarter s).1*gradChar n y k (a/2)+
 hm n a y w (-(a/2)) (quarter s).2*gradChar n y k (-(a/2))
lemma texp (s:Bool)(v x:ℝ):trigFn s (v*x)=(quarter s).1*W v x+(quarter s).2*W (-v) x:=by
 cases s <;>
   simp only[trigFn,quarter,ite_false,ite_true,Bool.false_eq_true,Complex.ofReal_sin,Complex.ofReal_cos,Complex.sin,Complex.cos,W]
 all_goals
   push_cast
   rw[show (v:ℂ)*x*I=(v:ℂ)*I*x by ring,
      show -((v:ℂ)*x)*I= -(v:ℂ)*I*x by ring];ring
lemma kwave(n:ℕ)(a y w v x:ℝ)(z:ℂ):
 hm n a y w v z * P n y v x=(((a:ℂ)*I)*((x-y:ℝ):ℂ))^n*(z*W v (x-w)):=by
 unfold hm P
 rw[show ((a:ℂ)*I)*((x-y:ℝ):ℂ)=(a:ℂ)*(I*((x-y:ℝ):ℂ)) by ring,mul_pow,
  show x-w=(y-w)+(x-y) by ring,w_add];ring
lemma trig_reduction(s:Bool)(n:ℕ)(a y w:ℝ)(k:ℤ):
 Operator.physCoeff (trigProd s n a y w 0) k=trigPhysical s n a y w k:=by
 have E:trigProd s n a y w 0=
   fun x=>hm n a y w (a/2) (quarter s).1 * P n y (a/2) x+
    hm n a y w (-(a/2)) (quarter s).2 * P n y (-(a/2)) x:=by
  funext x;rw[first_trig,texp,kwave,kwave];ring
 rw[E,physical_add _ (continuous_const.mul (p_cont ..)) (continuous_const.mul (p_cont ..)),
    physical_scale,physical_scale]
 unfold trigPhysical gradChar
 rw[parameter_moment]
 rfl
/-- Both true source rows at every nonlinear moment order are obtained
from frequency derivatives of just the interval and Beta characteristics.
The two different shifts are essential and kept separately. -/
theorem source_fourier(s:Bool)(n:ℕ)(a:ℝ)(k:ℤ):
 Operator.physCoeff (fun x=>component s (pairAt a x (source n))) k =
 (basePref s/(Real.sin (a/2):ℂ))*(trigPhysical s n a 0 1 k-trigPhysical s n a 1 0 k):=by
 rw[←funext (base_ident s n a)]
 change Operator.physCoeff (fun x=>(basePref s/(Real.sin (a/2):ℂ))*trigProd s n a 0 1 0 x+
   (-(basePref s/(Real.sin (a/2):ℂ)))*trigProd s n a 1 0 0 x) k=_
 rw[physical_add _ (continuous_const.mul (cont_jet (trig_chain s n a 0 1) 0))
  (continuous_const.mul (cont_jet (trig_chain s n a 1 0) 0)),physical_scale,physical_scale,trig_reduction,trig_reduction];ring
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
