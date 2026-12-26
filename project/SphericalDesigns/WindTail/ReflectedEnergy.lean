import SphericalDesigns.WindTail.FieldNorm
namespace SphericalDesigns.Mask.Tail
open Real Set Finset MeasureTheory Coefficients
open scoped Interval
noncomputable section
set_option maxHeartbeats 1200000
lemma reflect_core(r l:ℕ)(θ:ℝ):
 pg r l (2*π-θ)=(-1:ℝ)^r*pg r l θ ∧ ph r l (2*π-θ)=(-1:ℝ)^r*ph r l θ ∧
 pw r l (2*π-θ)=(-1:ℝ)^r*pw r l θ:=by
 have sg: (-sin θ)^r=(-1:ℝ)^r*(sin θ)^r:=by rw[←mul_pow,neg_one_mul]
 simp only[pg,ph,pw,sin_sub,cos_sub,sin_two_pi,cos_two_pi,zero_mul,one_mul,zero_sub,zero_add,add_zero,neg_sq,sg]
 refine ⟨?_,?_,?_⟩ <;>ring
lemma reflect_fields(r k:ℕ)(a:Fin (k+1)→ℝ)(θ:ℝ):
 Nsum r k a (2*π-θ)=-((-1:ℝ)^r)*Nsum r k a θ ∧ Esum r k a (2*π-θ)=-((-1:ℝ)^r)*Esum r k a θ ∧
 deriv (Nsum r k a) (2*π-θ)=(-1:ℝ)^r*deriv (Nsum r k a) θ ∧
 deriv (Esum r k a) (2*π-θ)=(-1:ℝ)^r*deriv (Esum r k a) θ:=by
 simp_rw[(native_jets ..).1.deriv,(native_jets ..).2.deriv]
 simp only[Nsum,Esum,north_site,east_site,modeSum,(reflect_core ..).1,(reflect_core ..).2.1,(reflect_core ..).2.2,
   sin_sub,cos_sub,sin_two_pi,cos_two_pi,zero_mul,one_mul,zero_sub,zero_add,add_zero,mul_sum]
 constructor
 · apply sum_congr rfl;intros;ring
 constructor
 · apply sum_congr rfl;intros;ring
 constructor
 · apply sum_congr rfl;intros;ring
 · simp only[mul_sub,←sum_sub_distrib,mul_sum,←sum_sub_distrib];apply sum_congr rfl;intros;ring
def fieldPair(r k L:ℕ)(a:Fin (k+1)→ℝ)(d:Bool)(z:ℝ):ℝ:=
 if d then (deriv (scaledField L (Nsum r k a)) z)^2+(deriv (scaledField L (Esum r k a)) z)^2
 else (scaledField L (Nsum r k a) z)^2+(scaledField L (Esum r k a) z)^2
lemma reflection_squared(r k L:ℕ)(a:Fin (k+1)→ℝ)(lp:0<L)(d:Bool)(z:ℝ):
 fieldPair r k L a d (2*π*L-z)=fieldPair r k L a d z:=by
 have ln:(L:ℝ)≠0:=by exact_mod_cast lp.ne'
 have aeq:(2*π*L-z)/(L:ℝ)=2*π-z/L:=by field_simp
 obtain ⟨n,e,dn,de⟩:=reflect_fields r k a (z/L)
 have sign:((-1:ℝ)^r)^2=1:=by rw[pow_right_comm];norm_num
 have ne(t:ℝ):HasDerivAt (Nsum r k a) (deriv (Nsum r k a) t) t:=(native_jets r k a t).1.differentiableAt.hasDerivAt
 have ee(t:ℝ):HasDerivAt (Esum r k a) (deriv (Esum r k a) t) t:=(native_jets r k a t).2.differentiableAt.hasDerivAt
 cases d
 · simp only[fieldPair,Bool.false_eq_true,ite_false,scaledField,aeq,n,e,div_pow,mul_pow,neg_sq,sign,one_mul]
 · simp only[fieldPair,ite_true,(scaled_der (L:=L) (ne _)).deriv,(scaled_der (L:=L) (ee _)).deriv,aeq,dn,de,div_pow,mul_pow,sign,one_mul]
theorem reflected_integral(r k L:ℕ)(a:Fin (k+1)→ℝ)(lp:0<L)(d:Bool):
 (∫z in π*L..2*π*L,|wScale L z| *fieldPair r k L a d z)=
 (∫z in (0:ℝ)..π*L,wScale L z*fieldPair r k L a d z):=by
 have ln:(L:ℝ)≠0:=by exact_mod_cast lp.ne'
 have lp':0<(L:ℝ):=by exact_mod_cast lp
 let S:=fun z=>|wScale L z| *fieldPair r k L a d z
 have eq:=intervalIntegral.integral_comp_sub_left (a:=(0:ℝ)) (b:=π*L) S (2*π*(L:ℝ))
 rw[show 2*π*(L:ℝ)-π*L=π*L by ring,sub_zero] at eq
 rw[←eq];apply intervalIntegral.integral_congr
 intro z hz;dsimp only[S]
 rw[reflection_squared _ _ _ _ lp]
 congr 1
 simp only[wScale,show (2*π*L-z)/(L:ℝ)=2*π-z/L by field_simp,sin_sub,sin_two_pi,cos_two_pi,zero_mul,one_mul,zero_sub,mul_neg,abs_neg]
 rw[uIcc_of_le (mul_nonneg pi_pos.le lp'.le)] at hz
 exact abs_of_nonneg (mul_nonneg lp'.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hz.1 lp'.le) ((div_le_iff₀ lp').mpr hz.2)))
#print axioms reflected_integral
end
end SphericalDesigns.Mask.Tail
