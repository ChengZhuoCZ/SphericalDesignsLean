import SphericalDesigns.LatitudeJetDerivative
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex MeasureTheory
noncomputable section
set_option maxHeartbeats 1300000
def halo(x:ℝ):ℝ:=C0*(D^2-x^2)^12
lemma halo_der(x:ℝ):HasDerivAt halo (-24*x*dens x) x:=by
 convert ((((hasDerivAt_const x (D^2)).sub ((hasDerivAt_id x).pow 2)).pow 12).const_mul C0) using 1
 simp only[Nat.reduceSub,Nat.cast_ofNat,Pi.sub_apply,Pi.pow_apply,mul_one,id_eq];unfold dens;ring
lemma halo_edge:halo D=0 ∧ halo (-D)=0:=by unfold halo;constructor <;>ring
/-- Exact differential equation for the characteristic of the clipped Beta(12,12)
density. Both endpoint terms vanish. The second coefficient is 24, not 25. -/
theorem beta_ode(s:ℝ):
 (s:ℂ)*Bjet 2 s+24*Bjet 1 s+(s:ℂ)*(D:ℂ)^2*Bjet 0 s=0:=by
 let f:=fun x:ℝ=> -I*(halo x:ℂ)*W s x
 let g:=fun x:ℝ=>(s:ℂ)*bint 2 s x+24*bint 1 s x+(s:ℂ)*(D:ℂ)^2*bint 0 s x
 have d(x:ℝ):HasDerivAt f (g x) x:=by
  convert (((halo_der x).ofReal_comp.const_mul (-I)).mul (w_deriv s x)) using 1
  unfold g bint P halo dens
  simp only[sub_zero,pow_zero,one_mul,pow_one];push_cast
  ring_nf;simp only[Complex.I_sq];ring
 have c:Continuous g:=((continuous_const.mul (bc ..)).add (continuous_const.mul (bc ..))).add (continuous_const.mul (bc ..))
 have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:= -D) (b:=D) (fun x _=>d x) (c.intervalIntegrable ..)
 have ed:f D=0 ∧ f (-D)=0:=by simp[f,halo_edge.1,halo_edge.2]
 rw[ed.1,ed.2,sub_self] at h;unfold g at h
 have a:Continuous (fun x:ℝ=>(s:ℂ)*bint 2 s x):=continuous_const.mul (bc ..)
 have b:Continuous (fun x:ℝ=>(24:ℂ)*bint 1 s x):=continuous_const.mul (bc ..)
 have e:Continuous (fun x:ℝ=>(s:ℂ)*(D:ℂ)^2*bint 0 s x):=continuous_const.mul (bc ..)
 rw[intervalIntegral.integral_add ((a.add b).intervalIntegrable ..) (e.intervalIntegrable ..),
  intervalIntegral.integral_add (a.intervalIntegrable ..) (b.intervalIntegrable ..)] at h
 simp only[intervalIntegral.integral_const_mul] at h
 exact h
theorem beta_ode_jet(n:ℕ)(s:ℝ):
 (s:ℂ)*Bjet (n+3) s+((n:ℂ)+25)*Bjet (n+2) s+
 (s:ℂ)*(D:ℂ)^2*Bjet (n+1) s+((n:ℂ)+1)*(D:ℂ)^2*Bjet n s=0:=by
 induction n generalizing s with
 | zero=>
   let u:=(((hasDerivAt_id s).ofReal_comp.mul (Bjet_step 2 s)).add ((Bjet_step 1 s).const_mul (24:ℂ))).add (((hasDerivAt_id s).ofReal_comp.mul_const ((D:ℂ)^2)).mul (Bjet_step 0 s))
   have z:=u.deriv
   change deriv (fun x:ℝ=>(x:ℂ)*Bjet 2 x+24*Bjet 1 x+(x:ℂ)*(D:ℂ)^2*Bjet 0 x) s = _ at z
   rw[show (fun x:ℝ=>(x:ℂ)*Bjet 2 x+24*Bjet 1 x+(x:ℂ)*(D:ℂ)^2*Bjet 0 x)=fun _=>0 by funext x;exact beta_ode x,deriv_const] at z
   norm_num only[Nat.cast_zero,zero_add,one_mul,id_eq,Complex.ofReal_one,Nat.reduceAdd] at z ⊢
   linear_combination -z
 | succ n ih=>
   let c:ℂ:=(n:ℂ)+25
   let d:ℂ:=((n:ℂ)+1)*(D:ℂ)^2
   let u:=((((hasDerivAt_id s).ofReal_comp.mul (Bjet_step (n+3) s)).add ((Bjet_step (n+2) s).const_mul c)).add (((hasDerivAt_id s).ofReal_comp.mul_const ((D:ℂ)^2)).mul (Bjet_step (n+1) s))).add ((Bjet_step n s).const_mul d)
   have z:=u.deriv
   change deriv (fun x:ℝ=>(x:ℂ)*Bjet (n+3) x+c*Bjet (n+2) x+(x:ℂ)*(D:ℂ)^2*Bjet (n+1) x+d*Bjet n x) s = _ at z
   rw[show (fun x:ℝ=>(x:ℂ)*Bjet (n+3) x+c*Bjet (n+2) x+(x:ℂ)*(D:ℂ)^2*Bjet (n+1) x+d*Bjet n x)=fun _=>0 by funext x;exact ih x,deriv_const] at z
   simp only[id_eq,Complex.ofReal_one,Nat.cast_succ,c,d] at z ⊢
   linear_combination -z

#print axioms beta_ode_jet
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
