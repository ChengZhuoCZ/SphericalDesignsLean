import SpinShell.Raise
open Polynomial
open scoped Polynomial BigOperators
namespace SphereCert.SpinShell
noncomputable section
def eastBand : Band:=⟨1/2,0,1/2⟩
theorem euler_quad (c s:ℝ):
 X*(quad c s).derivative-quad c s=C s*polyBand eastBand:=by
 unfold quad polyBand eastBand
 simp only[derivative_sub,derivative_add,derivative_C_mul, derivative_X,derivative_C,derivative_pow,
    Nat.cast_ofNat,Nat.reduceSub,pow_one,mul_one]
 apply Polynomial.funext;intro z;simp;ring
theorem euler_qpow (n:ℕ)(c s:ℝ):
 X*(quad c s^(n+1)).derivative - C ((n:ℝ)+1)*(quad c s^(n+1)) =
 C ((n:ℝ)+1)*(quad c s^n*(C s*polyBand eastBand)):=by
 rw[←euler_quad,derivative_pow_succ,pow_succ];simp only[map_add,map_one,C_eq_natCast];ring
lemma euler_coeff (p:ℝ[X])(j:ℕ):(X*p.derivative).coeff j=(j:ℝ)*p.coeff j:=by
 cases j with
 | zero=>simp
 | succ j=>rw[coeff_X_mul,coeff_derivative];push_cast;ring
/-- No inverse sine: this identity is valid even at s=0.  The signed order
is i-(n+1), hence the zero-frequency term vanishes and reflection is automatic. -/
theorem east_without_singular (n:ℕ)(i:Fin (2*n+3))(c s:ℝ):
 ((i.val:ℝ)-((n:ℝ)+1))*trueShell (n+1) i.val c s =
 s*((n:ℝ)+1)*advance (liftCol eastBand) (fun k:Fin (2*n+1)=>trueShell n k.val c s) i:=by
 rw[←weighted_mixed, trueShell]
 have h:=congrArg (fun p:ℝ[X]=>p.coeff i.val) (euler_qpow n c s)
 dsimp only at h
 rw[show quad c s^n*(C s*polyBand eastBand)=C s*(quad c s ^n*polyBand eastBand) by ring] at h
 simp only[coeff_sub,euler_coeff,coeff_C_mul] at h
 linear_combination weight (n+1) i.val*h
def flip (i:ℕ):ℝ:=(-1:ℝ)^(i/2)
lemma flip_sq (i:ℕ):(flip i)^2=1:=by unfold flip;rw[←pow_mul,Nat.mul_comm,pow_mul];norm_num
lemma flip_two (i:ℕ):flip (i+2) = - flip i:=by
 unfold flip
 rw[show (i+2)/2=i/2+1 by omega,pow_succ];ring
lemma east_conjugate {N:ℕ} (k:Fin (N+1))(i:Fin (N+3)):
 spread k (liftCol eastBand k) i =
 -flip i.val * (spread k (Tcol 0 1 k) i) * flip k.val:=by
 by_cases h0:i=p0 k
 · subst i
   simp (disch:=omega) only[spread,liftCol,eastBand,p0,p1,p2,Fin.ext_iff,Tcol,TB,eq_self,ite_true,
     if_neg (show k.val≠k.val+1 by omega),if_neg (show k.val≠k.val+2 by omega),add_zero]
   linear_combination Real.sqrt (V k)*Real.sqrt (V k+1)*(-(flip_sq k.val))
 · by_cases h1:i=p1 k
   · subst i
     simp (disch:=omega) [spread,liftCol,eastBand,p0,p1,p2,Fin.ext_iff,Tcol,TB]
   · by_cases h2:i=p2 k
     · subst i
       simp (disch:=omega) only[spread,liftCol,eastBand,p0,p1,p2,Fin.ext_iff,Tcol,TB,eq_self,ite_true,
        if_neg (show k.val+2≠k.val by omega),if_neg (show k.val+2≠k.val+1 by omega),zero_add,add_zero,flip_two]
       linear_combination Real.sqrt (U k)*Real.sqrt (U k+1)*(-(flip_sq k.val))
     · simp[spread,h0,h1,h2]
theorem east_contract {N:ℕ}(x:Fin (N+1)→ℝ):
 (∑ i,(advance (liftCol eastBand) x i)^2)≤∑ k,(x k)^2:=by
 have h:=degree_contract 0 1 (by norm_num) (fun k:Fin (N+1)=>flip k.val*x k)
 simp only[mul_pow,flip_sq,one_mul] at h
 have e (i:Fin (N+3)): advance (liftCol eastBand) x i=
   (-flip i.val)*advance (Tcol 0 1) (fun k=>flip k.val*x k) i:=by
   unfold advance spreadMat
   rw[mul_div_assoc',Finset.mul_sum]
   congr 1;apply Finset.sum_congr rfl;intro k _
   rw[east_conjugate];ring
 simp_rw[e,mul_pow,neg_sq,flip_sq,one_mul]
 exact h
#print axioms east_without_singular
#print axioms east_contract
end
end SphereCert.SpinShell
