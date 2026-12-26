import SphericalDesigns.LatitudeBetaJetNumbers
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 1600000
def slopeTerm(j:ℕ)(s:ℝ):ℝ:=term j s*s/(400*(2*j+25))
lemma slope_monom(j:ℕ)(s:ℝ):slopeTerm j s=
 s^(2*j+1)/((2*j+1).factorial:ℝ)*(-1:ℝ)^j*(moments (j+1):ℝ):=by
 unfold slopeTerm term;rw[moments,Nat.factorial_succ,pow_succ];push_cast
 have nf:((2*j).factorial:ℝ)≠0:=by exact_mod_cast Nat.factorial_ne_zero _
 have d:(2*(j:ℝ)+25)≠0:=by positivity
 have d1:(2*(j:ℝ)+1)≠0:=by positivity
 field_simp <;>ring
lemma sin_even(n:ℕ):signRot true (2*n)=0:=by
 induction n with
 | zero=>simp[signRot,BoxFFT.Param.angleTerms]
 | succ n ih=>rw[Nat.mul_succ];simp only[signRot,ite_true,BoxFFT.Param.angleTerms] at ih ⊢;rw[ih,neg_zero]
lemma sin_odd(n:ℕ):signRot true (2*n+1)=(-1:ℝ)^n:=by simp only[signRot,ite_true,BoxFFT.Param.angleTerms];rw[evenSign,sign_even]
lemma slope_poly(n:ℕ)(s:ℝ):jetApprox true 1 (2*n+1) s=∑j∈range (n+1),slopeTerm j s:=by
 induction n with
 |zero=>norm_num[jetApprox,slopeTerm,term,signRot,momentQ,moments,BoxFFT.Param.angleTerms,Nat.factorial,Finset.sum_range_succ] <;>ring
 |succ n ih=>
  unfold jetApprox at ih ⊢
  rw[show 2*(n+1)+1+1=(2*n+1+1)+1+1 by omega,sum_range_succ,sum_range_succ,ih,
   show 2*n+1+1=2*(n+1) by omega,sin_even,mul_zero,zero_mul,add_zero]
  rw[show 2*n+3=2*(n+1)+1 by omega,sin_odd]
  conv_rhs=>rw[sum_range_succ]
  rw[slope_monom,show 1+(2*(n+1)+1)=2*(n+1+1) by omega,mom2]
lemma first_real(s:ℝ):Bjet 1 s=(-(jetMoment true 1 s):ℝ):=by
 let f:=fun x:ℝ=>dens x*x*Real.cos (s*x)
 have ng:∀x:ℝ,f (-x)= -f x:=by intro x;unfold f dens;simp only[mul_neg,Real.cos_neg,neg_sq];ring
 have h:=intervalIntegral.integral_comp_neg (a:= -D) (b:=D) f
 rw[neg_neg] at h;simp only[ng,intervalIntegral.integral_neg] at h
 have z:jetMoment false 1 s=0:=by
  change (∫x in -D..D,dens x*x^1*Real.cos (s*x))=0;simp only[pow_one]
  change (∫x in -D..D,f x)=0;linarith only[h]
 rw[calc_jet,z];push_cast;ring_nf;simp[Complex.I_sq]
/-- One identical term stream for both initial data. The second slot encloses
the negative derivative; it is negated only once when forming b'(s). -/
def bothScan(Q:ℕ)(b:ZBox):ℕ→ZBox×ZBox×ZBox
 | 0=>let u:ZBox:=⟨Q,Q⟩
      (u,u,divPos b 10000)
 | j+1=>let u:=bothScan Q b j
        let t:=divPos (negB (mulOut Q u.1 (mulOut Q b b))) (400*(2*j+2)*(2*j+25))
        (t,plusB u.2.1 t,plusB u.2.2 (divPos (mulOut Q t b) (400*(2*(j+1)+25))))
theorem bothScan_sound{Q:ℕ}(qp:0<Q){s:ℝ}{b:ZBox}(hb:b.Holds Q s)(n:ℕ):
 let v:=bothScan Q b n
 v.1.Holds Q (term n s) ∧ v.2.1.Holds Q (∑j∈range (n+1),term j s) ∧
 v.2.2.Holds Q (∑j∈range (n+1),slopeTerm j s):=by
 have qpi:0<(Q:ℤ):=by exact_mod_cast qp
 have bs:=mulOut_sound qpi hb hb;rw[←sq] at bs
 induction n with
 |zero=>
  simp only[bothScan,Finset.sum_range_succ,Finset.sum_range_zero,zero_add]
  have e:term 0 s=1:=by norm_num[term,moments]
  rw[e];refine ⟨by simp[ZBox.Holds],by simp[ZBox.Holds],?_⟩
  have e2:slopeTerm 0 s=s/10000:=by unfold slopeTerm;rw[e];norm_num
  rw[e2];exact divPos_sound (by decide:0<(10000:ℤ)) hb
 |succ j ih=>
  dsimp only at ih
  have t:=divPos_sound (d:=400*(2*(j:ℤ)+2)*(2*j+25)) (by positivity) (negB_sound (mulOut_sound qpi ih.1 bs))
  simp only[Int.cast_mul,Int.cast_add,Int.cast_ofNat,Int.cast_natCast,←next] at t
  have u:=divPos_sound (d:=400*(2*((j:ℤ)+1)+25)) (by positivity) (mulOut_sound qpi t hb)
  simp only[Int.cast_mul,Int.cast_add,Int.cast_natCast,Int.cast_ofNat,←Nat.cast_succ] at u
  dsimp only[bothScan]
  simp only[Finset.sum_range_succ (fun j=>term j s) (j+1),Finset.sum_range_succ (fun j=>slopeTerm j s) (j+1)];exact ⟨t,plusB_sound ih.2.1 t,plusB_sound ih.2.2 u⟩
#print axioms bothScan_sound
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
