import SphericalDesigns.PolarTrueCells
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1300000
set_option exponentiation.threshold 1024
def rapidPow(n:ℕ)(z:Box)(j:ℕ):Box:=match n with
 | 0=>Numeric.ident Q300
 | d+1=>let u:=rapidPow d z (j/2);let v:=mulB Q300 u u
          if j%2=0 then v else mulB Q300 v z
theorem rapidPow_ok{b:Box}{z:ℂ}(v:Holds Q300 b z)(n j:ℕ)(h:j<2^n):
 Holds Q300 (rapidPow n b j) (z^j):=by
 induction n generalizing j with
 |zero=>
  have e:j=0:=by simpa using h
  subst j;simpa [rapidPow] using Numeric.ident_ok Q300
 |succ n ih=>
  have hj:j/2<2^n:=by rw[pow_succ] at h;omega
  have u:=ih (j/2) hj
  have sq:=hmul (by decide:0<(Q300:ℤ)) u u
  unfold rapidPow;split
  · rename_i he; convert sq using 1
    rw[←pow_add];congr 1;omega
  · rename_i he; convert hmul (by decide:0<(Q300:ℤ)) sq v using 1
    rw[←pow_add,←pow_succ];congr 1;omega
theorem phase_add(x y:ℝ):thetaPhase x*thetaPhase y=thetaPhase (x+y):=by
 simp only[thetaPhase_exp,←Complex.exp_add,Complex.ofReal_add,add_mul]
theorem phase_nat(x:ℝ)(j:ℕ):thetaPhase x^j=thetaPhase (x*j):=by
 induction j with
 |zero=>simp[thetaPhase]
 |succ j ih=>rw[pow_succ,ih,phase_add];push_cast;congr 1;ring
theorem phase_minus(x:ℝ):thetaPhase (-x)=starRingEnd ℂ (thetaPhase x):=by
 apply Complex.ext <;> simp only[thetaPhase_re,thetaPhase_im,Complex.conj_re,Complex.conj_im,Real.cos_neg,Real.sin_neg]
def thetaInput (L M x:ℚ):ℝ:=π*x/2
def rhoInput (L M x:ℚ):ℝ:=((M/L*x/2:ℚ):ℝ)
def permuteG(z:Box)(w:ZBox):Box:=⟨mulOut Q300 z.im w,mulOut Q300 z.re w⟩
lemma permuteG_ok{a:ℝ}{d:ℝ}{z:Box}{w:ZBox}(p:Holds Q300 z (thetaPhase a))(q:w.Holds Q300 d):
 Holds Q300 (permuteG z w) (I*thetaPhase (-a)*(d:ℂ)):=by
 constructor
 · simpa only[permuteG,thetaPhase_re,thetaPhase_im,Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,one_mul,mul_zero,sub_zero,zero_sub,neg_zero,mul_neg,neg_neg,add_zero,zero_add,Real.cos_neg,Real.sin_neg] using mulOut_sound (by decide:0<(Q300:ℤ)) p.2 q
 · simpa only[permuteG,thetaPhase_re,thetaPhase_im,Complex.mul_re,Complex.mul_im,Complex.I_re,Complex.I_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,one_mul,mul_zero,sub_zero,zero_sub,neg_zero,mul_neg,neg_neg,add_zero,zero_add,Real.cos_neg,Real.sin_neg] using mulOut_sound (by decide:0<(Q300:ℤ)) p.1 q
#print axioms rapidPow_ok
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
