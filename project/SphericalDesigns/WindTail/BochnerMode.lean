import SphericalDesigns.WindTail.Bochner
import SphericalDesigns.LegendreOrthogonality
namespace SphericalDesigns.Mask.Tail
open Real SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1800000
def pg(r l:ℕ)(t:ℝ):ℝ:=(sin t)^r*rawWave (r+2) l (cos t)
def ph(r l:ℕ)(t:ℝ):ℝ:=(sin t)^r*((r+2:ℝ)*cos t*rawWave (r+2) l (cos t)-
 (sin t)^2*rawWave (r+3) l (cos t))
def pw(r l:ℕ)(t:ℝ):ℝ:= -spec l*(sin t)^2*pg r l t-cos t*ph r l t+(r+2:ℝ)^2*pg r l t
lemma pg_phys (r l:ℕ)(t:ℝ):HasDerivAt (fun z=>(sin z)^2*pg r l z) (sin t*ph r l t) t:=by
 have h:=((hasDerivAt_sin t).pow (r+2)).mul (rawAngleD (r+2) l t)
 convert h using 1
 · funext z;simp only[pg,Pi.mul_apply,Pi.sub_apply,Pi.pow_apply,pow_add];ring
 · simp only[pg,ph,Pi.mul_apply,Pi.sub_apply,Pi.pow_apply,show r+2-1=r+1 by omega,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_ofNat,pow_add,pow_one]
   ring
lemma ph_phys(r n:ℕ)(t:ℝ):HasDerivAt (fun z=>sin z*ph r (n+1) z) (pw r (n+1) t) t:=by
 let l:=n+1
 have h1:=(((((hasDerivAt_sin t).pow (r+1)).mul (hasDerivAt_cos t)).mul
     (rawAngleD (r+2) l t)).const_mul (r+2:ℝ))
 have h2:=((hasDerivAt_sin t).pow (r+3)).mul (rawAngleD (r+3) l t)
 have D:=h1.sub h2
 convert D using 1
 · funext z;simp only [l,ph,Pi.mul_apply,Pi.sub_apply,Pi.pow_apply,pow_add,pow_one];ring
 · have ode:=realDegreeODE n (r+2) (cos t)
   have S:1-(cos t)^2=(sin t)^2:=by linarith only[sin_sq_add_cos_sq t]
   rw[S] at ode
   simp only [Nat.cast_add,Nat.cast_ofNat] at ode
   simp only [pw,pg,ph,spec,l,Pi.mul_apply,Pi.sub_apply,Pi.pow_apply,show r+2-1=r+1 by omega,Nat.add_sub_cancel,Nat.cast_add,Nat.cast_ofNat,Nat.cast_one,pow_add,pow_one,
    show r+3-1=r+2 by omega,show r+2+1=r+3 by omega,show r+3+1=r+2+2 by omega]
   linear_combination -(sin t)^r*(sin t)^2*ode -
       ((r:ℝ)+2)^2*(sin t)^r*rawWave (r+2) (n+1) (cos t)*(sin_sq_add_cos_sq t)
#print axioms ph_phys
end
end SphericalDesigns.Mask.Tail
