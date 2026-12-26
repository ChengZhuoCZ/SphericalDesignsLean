import SphericalDesigns.WindowFiber.Cover
import SphericalDesigns.ResidueParseval
namespace SphericalDesigns.Wind
open Real Finset Complex SphericalDesigns.Construction
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 1500000
lemma entry_comm(u v t:ℝ):entry u v t=entry v u t:=by unfold entry component;ring
lemma entry_reflect(u v t:ℝ):entry (-u) (-v) t=entry u v t:=by unfold entry component;simp only[neg_div,Real.sin_neg,Real.cos_neg];ring
lemma diag_reflect(u t:ℝ):diagR (-u) t=diagR u t:=by rw[diagR,entry_reflect];unfold diagR;ring
lemma Good.comm {u v t:ℝ}(h:Good u v t):Good v u t:=by
 exact ⟨h.2.1,h.1,by rw[mul_comm,entry_comm];exact h.2.2⟩
lemma Good.reflect {u v t:ℝ}(h:Good u v t):Good (-u) (-v) t:=by simpa only[Good,diag_reflect,entry_reflect] using h
lemma all_alias_pair(pass:∀(i:Fin 2)(j:Fin 32),seedPair i j=true)
 {a u v:ℝ}(al:1057/1000≤a)(ah:a≤1060/1000)(ul:-1≤u)(uh:u≤1)(vl:-1≤v)(vh:v≤1)(sep:|u-v|=a)(r:Bool):
 Good u v (valRadius r):=by
 have order(p q:ℝ)(a1:-1≤p)(a2:p≤1)(b1:-1≤q)(b2:q≤1)(eq:p-q=a):Good p q (valRadius r):=by
   rcases le_total p (a/2) with small|big
   · have e:=all_good_of pass al ah (u:=p) (by linarith) small r
     rwa[show p-a=q by linarith] at e
   · have e:=all_good_of pass al ah (u:= -q) (by linarith) (by linarith) r
     rw[show -q-a= -p by linarith] at e
     simpa only[neg_neg] using e.reflect.comm
 rcases le_total u v with h|h
 · rw[abs_of_nonpos (by linarith)] at sep;exact (order v u vl vh ul uh (by linarith)).comm
 · rw[abs_of_nonneg (by linarith)] at sep;exact order u v ul uh vl vh sep
def lane(i j d:Bool)(u t:ℝ):ℝ:=
 (if i then t else u)*(if d then u else 1)*(if j then Real.sin (u/2) else Real.cos (u/2))
abbrev Channel:=Bool×Bool×Bool
def rate(k:Channel):ℝ:=realCoeff k.1 k.2.1 k.2.2
def mult(k:Channel)(u t:ℝ):ℝ:=lane k.1 k.2.1 k.2.2 u t
theorem gram_formula(u v t:ℝ):(∑k:Channel,rate k*mult k u t*mult k v t)=entry u v t:=by
 simp only[Fintype.sum_prod_type,Fintype.sum_bool,rate,mult,lane,Bool.false_eq_true,if_false,if_true,entry,component];ring
lemma norms_combo (a b:ℝ)(x y:ℂ):
 ‖(a:ℂ)*x+(b:ℂ)*y‖^2=a^2*‖x‖^2+2*a*b*(x.re*y.re+x.im*y.im)+b^2*‖y‖^2:=by
 simp only[Complex.sq_norm,Complex.normSq_apply,Complex.add_re,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,Complex.mul_im,Complex.add_im];ring
theorem fiber_two(q:ℝ)(x y:ℂ){u v t:ℝ}(control:Good u v t):
 (21/10000+rem)*((u^2+t^2)*‖x‖^2+(v^2+t^2)*‖y‖^2)≤
 ∑k:Channel,rate k*‖(mult k u t:ℂ)*x+(mult k v t:ℂ)*y‖^2:=by
 apply (pair_coercive control x y).trans
 apply le_of_eq
 rw[←gram_formula u u,←gram_formula u v,←gram_formula v v]
 simp only[Finset.sum_mul,mul_sum,norms_combo,mul_add,Finset.sum_add_distrib]
 apply congrArg₂ (fun a b : ℝ => a+b)
 · apply congrArg₂ (fun a b : ℝ => a+b)
   · apply sum_congr rfl;intro k _;ring
   · apply congrArg₂ (fun a b : ℝ => a+b) <;>apply sum_congr rfl <;>intros <;>ring
 · apply sum_congr rfl;intro k _;ring
theorem fiber_one {u t:ℝ}(d:0<diagR u t)(x:ℂ):
 (21/10000+rem)*((u^2+t^2)*‖x‖^2)≤∑k:Channel,rate k*‖(mult k u t:ℂ)*x‖^2:=by
 have dg:(21/10000+rem)*(u^2+t^2)≤entry u u t:=by
  apply le_trans (mul_le_mul_of_nonneg_right remainder_strict.le (by positivity))
  exact (sub_pos.mp d).le
 apply le_trans (by convert mul_le_mul_of_nonneg_right dg (sq_nonneg ‖x‖) using 1 <;>ring)
 rw[←gram_formula,Finset.sum_mul]
 apply sum_le_sum;intro k _;rw[norm_mul,mul_pow,Complex.norm_real,Real.norm_eq_abs,sq_abs];apply le_of_eq;ring
#print axioms all_alias_pair
#print axioms fiber_two
end
end SphericalDesigns.Wind
