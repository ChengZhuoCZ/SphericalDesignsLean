import SphericalDesigns.PolarGridPowers
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1400000
set_option exponentiation.threshold 1024
def numul:=mulOut Q300
def realRQ:=ratCell Q300
def msub(x y:ZBox):ZBox:=plusB x (negB y)
theorem subH{x y:ZBox}{u v:ℝ}(a:x.Holds Q300 u)(b:y.Holds Q300 v):
 (msub x y).Holds Q300 (u-v):=by simpa only[msub,sub_eq_add_neg] using plusB_sound a (negB_sound b)
theorem mulH{x y:ZBox}{u v:ℝ}(a:x.Holds Q300 u)(b:y.Holds Q300 v):
 (numul x y).Holds Q300 (u*v):=mulOut_sound (by decide) a b
def spair(p c:Box):ZBox×ZBox:=
 ((mulB Q300 p c).im, (mulB Q300 p (conjugate c)).im)
lemma spair_ok{p c:Box}{h x:ℝ}(ph:Holds Q300 p (thetaPhase h))(ch:Holds Q300 c (thetaPhase x)):
 (spair p c).1.Holds Q300 (Real.sin (h+x)) ∧ (spair p c).2.Holds Q300 (Real.sin (h-x)):=by
 have a:=hmul (by decide:0<(Q300:ℤ)) ph ch
 have t:=hcj ch;rw[←phase_minus] at t
 have b:=hmul (by decide:0<(Q300:ℤ)) ph t
 rw[phase_add] at a b
 exact ⟨by simpa only[spair,thetaPhase_im] using a.2,by simpa only[spair,thetaPhase_im,sub_eq_add_neg] using b.2⟩
def core(L M x:ℚ)(p z d:Box)(cp xs:ZBox):ZBox:=
 let u:=M/L*x;let e:=1/L;let w:=numul (realRQ u) xs
 let sc:=spair p z
 let u1:=numul (msub cp w) (reciprocal Q300 sc.1)
 let u2:=numul (plusB cp w) (reciprocal Q300 sc.2)
 msub (numul (divPos d.re 8) (plusB u1 u2)) (realRQ (1/(2*(e^2-u^2))))
theorem core_ok(L M x:ℚ)(ll:L≠0)(mm:M≠0){p z d:Box}{cp xs:ZBox}
 (hp:Holds Q300 p (thetaPhase (π*((1/(2*M):ℚ):ℝ))))
 (hz:Holds Q300 z (thetaPhase (π*(x:ℝ)/2)))
 (hd:Holds Q300 d (thetaPhase (((M/L*x/2:ℚ):ℝ))))
 (hc:cp.Holds Q300 (cPrime L (winH L M) (1/L)))
 (hs:xs.Holds Q300 (xStar L (winH L M) (1/L)))
 (s₁:strict (spair p z).1)(s₂:strict (spair p z).2):
 (core L M x p z d cp xs).Holds Q300 (rawD L (winH L M) (1/L) (((M/L*x:ℚ):ℝ))):=by
 obtain ⟨_,hu,hv,_⟩:=cfreq_simpl ll mm x
 rw[←Rat.cast_mul] at hu hv
 have shp:π*((1/(2*M):ℚ):ℝ)+π*(x:ℝ)/2=π*(((1/M+x)/2:ℚ):ℝ):=by push_cast;ring
 have shm:π*((1/(2*M):ℚ):ℝ)-π*(x:ℝ)/2=π*(((1/M-x)/2:ℚ):ℝ):=by push_cast;ring
 obtain ⟨a,b⟩:=spair_ok hp hz;rw[shp,←hu] at a;rw[shm,←hv] at b
 have w:=mulH (ratCell_sound Q300 (M/L*x)) hs
 have u:=mulH (subH hc w) (reciprocal_ok (by decide) (of_decide_eq_true s₁) a)
 have v:=mulH (plusB_sound hc w) (reciprocal_ok (by decide) (of_decide_eq_true s₂) b)
 have d0:=hd.1;rw[thetaPhase_re] at d0
 have e:=subH (mulH (divPos_sound (d:=8) (by decide) d0) (plusB_sound u v)) (ratCell_sound Q300 (1/(2*((1/L)^2-(M/L*x)^2))))
 convert e using 1
 unfold rawD sfun;push_cast;ring
def out(L M x:ℚ)(p z d:Box)(cp xs:ZBox):Box:=if x=0 then zeroBox else
 let zz:=mulB Q300 (mulB Q300 z z) z
 permuteG zz (numul (core L M x p z d cp xs) (realRQ (1/(M/L*x))))
theorem output_ok(L M x:ℚ)(ll:L≠0)(mm:M≠0){p z d:Box}{cp xs:ZBox}
 (hp:Holds Q300 p (thetaPhase (π*((1/(2*M):ℚ):ℝ))))
 (hz:Holds Q300 z (thetaPhase (π*(x:ℝ)/2)))
 (hd:Holds Q300 d (thetaPhase (((M/L*x/2:ℚ):ℝ))))
 (hc:cp.Holds Q300 (cPrime L (winH L M) (1/L)))
 (hs:xs.Holds Q300 (xStar L (winH L M) (1/L)))
 (s₁:strict (spair p z).1)(s₂:strict (spair p z).2):
 Holds Q300 (out L M x p z d cp xs) (gRaw L ((M/L:ℚ):ℝ) x):=by
 by_cases h:x=0
 · subst x;simpa only[out,if_pos rfl,gRaw,Rat.cast_zero] using zeroBox_ok Q300
 have xn:(x:ℝ)≠0:=by exact_mod_cast h
 have q:=core_ok L M x ll mm hp hz hd hc hs s₁ s₂
 have ts:=hmul (by decide:0<(Q300:ℤ)) (hmul (by decide) hz hz) hz
 rw[phase_add,phase_add] at ts
 have w:=permuteG_ok ts (mulH q (ratCell_sound Q300 (1/(M/L*x))))
 rw[out,if_neg h,gRaw,if_neg xn]
 convert w using 1
 unfold winH;push_cast;rw[show -((π*(x:ℝ)/2+π*x/2)+π*x/2)= -(3/2)*π*x by ring];push_cast;ring
#print axioms output_ok
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
