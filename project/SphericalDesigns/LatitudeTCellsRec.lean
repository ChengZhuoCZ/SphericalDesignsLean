import SphericalDesigns.LatitudeJetConvolution
import SphericalDesigns.LatitudeFFTArithmetic
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Numeric
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 720000
def scale(q:ℕ)(s:ZBox)(u:Box):Box:=⟨mulOut q s u.re,mulOut q s u.im⟩
def neg(u:Box):Box:=⟨negB u.re,negB u.im⟩
def rot(u:Box):Box:=⟨negB u.im,u.re⟩
def minus(u v:Box):Box:=addB u (neg v)
def divided(u:Box)(d:ℕ):Box:=⟨divPos u.re d,divPos u.im d⟩
def ident(q:ℕ):Box:=⟨⟨q,q⟩,⟨0,0⟩⟩
theorem hscale{q:ℕ}(qp:0<q){s:ZBox}{w:Box}{a:ℝ}{b:ℂ}(ha:s.Holds q a)(hb:Holds q w b):
 Holds q (scale q s w) ((a:ℂ)*b):=by
 have hp:0<(q:ℤ):=by exact_mod_cast qp
 simpa only[Holds,scale,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,add_zero] using
   And.intro (mulOut_sound hp ha hb.1) (mulOut_sound hp ha hb.2)
theorem hneg{q:ℕ}{w:Box}{b:ℂ}(h:Holds q w b):Holds q (neg w) (-b):=by
 exact ⟨negB_sound h.1,negB_sound h.2⟩
theorem hminus{q:ℕ}{w z:Box}{a b:ℂ}(h:Holds q w a)(hh:Holds q z b):Holds q (minus w z) (a-b):=by
 simpa only[sub_eq_add_neg] using hadd h (hneg hh)
theorem hrot{q:ℕ}{w:Box}{a:ℂ}(h:Holds q w a):Holds q (rot w) (I*a):=by
 simpa only[Holds,rot,Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,one_mul,zero_mul,zero_sub,zero_add] using
   And.intro (negB_sound h.2) h.1
theorem hdiv{q d:ℕ}(dp:0<d){w:Box}{a:ℂ}(h:Holds q w a):Holds q (divided w d) (a/(d:ℂ)):=by
 have z:0<(d:ℤ):=by exact_mod_cast dp
 have l:=divPos_sound z h.1;have r:=divPos_sound z h.2
 simpa only[Holds,divided,Complex.div_natCast_re,Complex.div_natCast_im,Int.cast_natCast] using And.intro l r
lemma ident_ok(q:ℕ):Holds q (ident q) (1:ℂ):=by simp[Holds,ident,ZBox.Holds]
def run(q:ℕ)(si:ZBox)(e:Box):ℕ→Box×Box
 | 0=>(e,scale q si (neg (rot (minus e (ident q)))))
 | j+1=>let u:=run q si e j;(divided (rot u.1) (j+2),scale q si (minus u.1 u.2))
theorem trow{q:ℕ}{si:ZBox}{E:Box}{s:ℝ}(qp:0<q)(ns:s≠0)(ss:si.Holds q s⁻¹)(ee:Holds q E (W s 1))(j:ℕ):
 let b:=run q si E j
 Holds q b.1 (I^j*W s 1/(j+1).factorial) ∧ Holds q b.2 (intervalCoeff s j):=by
 induction j with
 |zero=>
  refine ⟨by simpa[run] using ee,?_⟩
  rw[intervalCoeff,if_neg ns]
  have p:=hscale qp ss (hneg (hrot (hminus ee (ident_ok q))))
  convert p using 1
  have d:(s:ℂ)≠0:=ofReal_ne_zero.mpr ns
  push_cast;field_simp;ring_nf;simp[Complex.I_sq] <;>ring
 |succ j ih=>
  dsimp only at ih
  refine ⟨?_,?_⟩
  · convert hdiv (d:=j+2) (by omega) (hrot ih.1) using 1
    rw[Nat.factorial_succ,pow_succ];push_cast;simp only[div_eq_mul_inv,mul_inv_rev];ring
  · rw[intervalCoeff,if_neg ns]
    convert hscale qp ss (hminus ih.1 ih.2) using 1
    push_cast;ring
#print axioms trow
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Numeric
