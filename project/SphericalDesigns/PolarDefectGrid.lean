import SphericalDesigns.PolarGridExpr
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1600000
/-- S, C′, X* and the unrounded even discrepancy on p. 6. These are *not* the
mass perturbations. All fields are real; the continuation at ±e is handled
separately, not by total field inversion in the quotient. -/
def sfun(H x:ℝ):ℝ:=1/(4*Real.sin (H*x))
def cPrime(L H e:ℝ):ℝ:=2*L^2*Real.sin (H*e)
def xStar(L H e:ℝ):ℝ:=(2*H/Real.cos (e/2)/e-cPrime L H e)/e
def rawD(L H e u:ℝ):ℝ:=
 Real.cos (u/2)/2*((cPrime L H e-u*xStar L H e)*sfun H (e+u)+
      (cPrime L H e+u*xStar L H e)*sfun H (e-u))-1/(2*(e^2-u^2))
def gRaw(L a x:ℝ):ℂ:=
 if x=0 then 0 else
 I*thetaPhase (-(3/2)*π*x)*((rawD L (π/(2*a)) (1/L) (a*x)/(a*x):ℝ):ℂ)
def cpE(L M:ℚ):Expr:=Expr.rat (2*L^2)*Expr.trig true true (1/(2*M))
def xE(L M:ℚ):Expr:=
 (Expr.rat (L^2/M)*Expr.pi/Expr.trig false false (1/(2*L)) - cpE L M)*Expr.rat L
def dE(L M x:ℚ):Expr:=
 let a:=M/L; let u:=a*x;let e:=1/L;let cp:=cpE L M;let xs:=xE L M
 let s₁:=Expr.rat 1/(Expr.rat 4*Expr.trig true true ((1/M+x)/2))
 let s₂:=Expr.rat 1/(Expr.rat 4*Expr.trig true true ((1/M-x)/2))
 Expr.trig false false (u/2)*Expr.rat (1/2)*
    ((cp-Expr.rat u*xs)*s₁ + (cp+Expr.rat u*xs)*s₂) - Expr.rat (1/(2*(e^2-u^2)))
def winH (L M:ℚ):ℝ:=π/(2*((M/L:ℚ):ℝ))
lemma cfreq_simpl {L M:ℚ}(hl:L≠0)(hm:M≠0)(x:ℚ):
 let e:ℝ:=1/(L:ℝ);let a:ℝ:=((M/L:ℚ):ℝ)
 winH L M*e=π*((1/(2*M):ℚ):ℝ) ∧
 winH L M*(e+a*x)=π*(((1/M+x)/2:ℚ):ℝ) ∧
 winH L M*(e-a*x)=π*(((1/M-x)/2:ℚ):ℝ) ∧
 2*winH L M/e=π*((L^2/M:ℚ):ℝ):=by
 have ml:(M:ℝ)≠0:=by exact_mod_cast hm
 have ll:(L:ℝ)≠0:=by exact_mod_cast hl
 unfold winH;dsimp only;push_cast;constructor
 · field_simp <;> ring
 constructor
 · field_simp <;> ring
 constructor <;>field_simp <;> ring
theorem cp_eq {L M:ℚ}(hl:L≠0)(hm:M≠0):(cpE L M).val=cPrime L (winH L M) (1/L):=by
 have h:=(cfreq_simpl hl hm 0).1
 simp only[cpE,mul_v,rat_v,Expr.val,ite_true,cPrime,h,Rat.cast_mul,Rat.cast_ofNat,Rat.cast_pow]
theorem xs_eq {L M:ℚ}(hl:L≠0)(hm:M≠0):(xE L M).val=xStar L (winH L M) (1/L):=by
 have h:=(cfreq_simpl hl hm 0).2.2.2
 have ll:(L:ℝ)≠0:=by exact_mod_cast hl
 unfold xE xStar;simp only[mul_v,sub_v,div_v,rat_v,Expr.val,ite_false,cp_eq hl hm]
 have angle:((1/(2*L):ℚ):ℝ)=1/(L:ℝ)/2:=by push_cast;ring
 rw[angle];change _*(L:ℝ)=(_-_) / (1/(L:ℝ))
 rw[show 2*winH L M/Real.cos (1/(L:ℝ)/2)/(1/(L:ℝ)) =
       (2*winH L M/(1/(L:ℝ)))/Real.cos (1/(L:ℝ)/2) by ring,h]
 simp only[Bool.false_eq_true,ite_false,one_div,inv_inv,div_inv_eq_mul];ring
theorem de_eq {L M:ℚ}(hl:L≠0)(hm:M≠0)(x:ℚ):
 (dE L M x).val=rawD L (winH L M) (1/L) (((M/L*x:ℚ):ℝ)):=by
 obtain ⟨_,h₁,h₂,_⟩:=cfreq_simpl hl hm x
 simp only[dE,rawD,sfun,mul_v,rat_v,div_v,sub_v,add_v,Expr.val,ite_false,ite_true,cp_eq hl hm,xs_eq hl hm]
 rw[←Rat.cast_mul] at h₁ h₂
 rw[h₁,h₂]
 push_cast;ring
def gRe(L M x:ℚ):Expr:= if x=0 then .rat 0 else
 Expr.trig true true (3*x/2)*(dE L M x/Expr.rat (M/L*x))
def gIm(L M x:ℚ):Expr:= if x=0 then .rat 0 else
 Expr.trig false true (3*x/2)*(dE L M x/Expr.rat (M/L*x))
theorem g_components {L M:ℚ}(hl:L≠0)(hm:M≠0)(x:ℚ):
 (gRe L M x).val=(gRaw L ((M/L:ℚ):ℝ) x).re ∧ (gIm L M x).val=(gRaw L ((M/L:ℚ):ℝ) x).im:=by
 by_cases z:x=0
 · subst x;norm_num[gRe,gIm,gRaw,Expr.val]
 have z':(x:ℝ)≠0:=by exact_mod_cast z
 simp only[gRe,gIm,if_neg z,mul_v,div_v,rat_v,de_eq hl hm,Expr.val,ite_true,ite_false,gRaw,if_neg z',thetaPhase,
    Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,
    Complex.add_re,Complex.add_im,zero_mul,mul_zero,one_mul,mul_one,sub_zero,add_zero,zero_add,zero_sub]
 have ang:-(3/2:ℝ)*π*x= -(π*((3*x/2:ℚ):ℝ)):=by push_cast;ring
 rw[ang,Real.sin_neg,Real.cos_neg];simp only[neg_neg,neg_zero,zero_sub,sub_neg_eq_add,zero_add]
 unfold winH;rw[←Rat.cast_mul];exact ⟨rfl,rfl⟩
#print axioms de_eq
#print axioms g_components
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
