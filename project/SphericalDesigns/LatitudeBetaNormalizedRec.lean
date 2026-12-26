import SphericalDesigns.LatitudeBetaBessel
import SphericalDesigns.LatitudeJetConvolution
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1100000
def bn(r:ℕ)(s:ℝ):ℂ:=Bjet r s/(r.factorial:ℂ)
lemma bn_start(s:ℝ)(h:s≠0):
 bn 2 s= -(24*bn 1 s+(s:ℂ)*(D:ℂ)^2*bn 0 s)/(2*(s:ℂ)):=by
 have h0:(s:ℂ)≠0:=ofReal_ne_zero.mpr h
 apply (eq_div_iff (by exact mul_ne_zero (by norm_num) h0)).mpr
 unfold bn;norm_num only[Nat.factorial_zero,Nat.factorial_one,Nat.factorial_two,Nat.cast_one,Nat.cast_ofNat,div_one]
 linear_combination beta_ode s
lemma bn_step(n:ℕ)(s:ℝ)(h:s≠0):
 bn (n+3) s= -(((n:ℂ)+25)*((n:ℂ)+2)*bn (n+2) s+
 (s:ℂ)*(D:ℂ)^2*bn (n+1) s+(D:ℂ)^2*bn n s)/((s:ℂ)*((n:ℂ)+3)*((n:ℂ)+2)):=by
 have d2:((n:ℂ)+2)≠0:=by exact_mod_cast (show n+2≠0 by omega)
 have d3:((n:ℂ)+3)≠0:=by exact_mod_cast (show n+3≠0 by omega)
 have d1:((n:ℂ)+1)≠0:=by exact_mod_cast n.succ_ne_zero
 have f:(n.factorial:ℂ)≠0:=by exact_mod_cast n.factorial_ne_zero
 apply (eq_div_iff (mul_ne_zero (mul_ne_zero (ofReal_ne_zero.mpr h) d3) d2)).mpr
 have free(j:ℕ):bn j s*(j.factorial:ℂ)=Bjet j s:=by
  unfold bn;exact div_mul_cancel₀ _ (by exact_mod_cast Nat.factorial_ne_zero j)
 have z:=beta_ode_jet n s
 rw[←free (n+3),←free (n+2),←free (n+1),←free n] at z
 simp only[Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ] at z
 apply mul_right_cancel₀ (mul_ne_zero d1 f)
 linear_combination (norm:=ring) z
def bsequence(s:ℝ)(b d:ℂ):ℕ→ℂ
 | 0=>b
 | 1=>d
 | 2=> -(24*d+(s:ℂ)*(D:ℂ)^2*b)/(2*(s:ℂ))
 | n+3=> -(((n:ℂ)+25)*((n:ℂ)+2)*bsequence s b d (n+2)+
 (s:ℂ)*(D:ℂ)^2*bsequence s b d (n+1)+(D:ℂ)^2*bsequence s b d n)/((s:ℂ)*((n:ℂ)+3)*((n:ℂ)+2))
theorem two_actual_moments(s:ℝ)(h:s≠0)(r:ℕ):
 betaSeries s r=bsequence s (Bjet 0 s) (Bjet 1 s) r:=by
 have a:betaSeries s r=bn r s:=by rw[bn,calc_jet];rfl
 rw[a];clear a
 induction r using Nat.strong_induction_on with
 | h r ih=>
  match r with
  | 0=>simp[bn,bsequence]
  | 1=>simp[bn,bsequence]
  | 2=>rw[bn_start s h];simp[bn,bsequence]
  | n+3=>rw[bn_step n s h,ih (n+2) (by omega),ih (n+1) (by omega),ih n (by omega),bsequence]
#print axioms two_actual_moments
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
