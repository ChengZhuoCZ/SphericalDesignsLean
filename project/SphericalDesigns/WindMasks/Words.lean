import Mathlib.Tactic
namespace SphericalDesigns.Mask
set_option maxHeartbeats 1300000
abbrev ZWord:=List ℤ
def eval (x:ℝ):ZWord→ℝ
 | []=>0
 | a::p=>(a:ℝ)+x*eval x p
def add:ZWord→ZWord→ZWord
 | [],b=>b
 | a::p,[]=>a::p
 | a::p,b::q=>(a+b)::add p q
def scale(a:ℤ)(p:ZWord):ZWord:=p.map (a*·)
def lin(a b:ℤ)(p:ZWord):ZWord:=add (scale a p) (0::scale b p)
def mul:ZWord→ZWord→ZWord
 | [],_=>[]
 | a::p,q=>add (scale a q) (0::mul p q)
theorem eval_add (x:ℝ)(p q:ZWord):eval x (add p q)=eval x p+eval x q:=by
 induction p generalizing q with
 |nil=>simp[eval,add]
 |cons a p ih=>cases q <;>simp only[eval,add,Int.cast_add,ih] <;>ring
theorem eval_scale (x:ℝ)(a:ℤ)(p:ZWord):eval x (scale a p)=a*eval x p:=by
 induction p with
 |nil=>simp[eval,scale]
 |cons k t ih=>change (((a*k:ℤ):ℝ)+x*eval x (scale a t))=_;rw[ih,Int.cast_mul];change _=(a:ℝ)*((k:ℝ)+x*eval x t);ring
theorem eval_lin(x:ℝ)(a b:ℤ)(p:ZWord):eval x (lin a b p)=((a:ℝ)+b*x)*eval x p:=by
 simp only[lin,eval_add,eval_scale,eval,Int.cast_zero,zero_add];ring
theorem eval_mul(x:ℝ)(p q:ZWord):eval x (mul p q)=eval x p*eval x q:=by
 induction p with
 |nil=>simp[eval,mul]
 |cons a r ih=>simp only[mul,eval_add,eval_scale,eval,ih,Int.cast_zero];ring
/-- Affine homogeneous transport, using only linear products. The two outputs
are a denominator power and the transported numerator multiplied by one
less power. Crucially, the test concerns all nonnegative real parameters. -/
def lift(a b k:ℤ):ZWord→ZWord×ZWord
 | []=>([1],[])
 | c::p=>let z:=lift a b k p;(lin k k z.1,add (scale c z.1) (lin a b z.2))
theorem lift_den (a b k:ℤ)(p:ZWord)(y:ℝ):
 eval y (lift a b k p).1=((k:ℝ)+k*y)^p.length:=by
 induction p with
 |nil=>simp[lift,eval]
 |cons h t ih=>simp only[lift,eval_lin,List.length_cons,ih,pow_succ];ring
theorem lift_value {a b k:ℤ}(p:ZWord)(y:ℝ)(nz:(k:ℝ)+k*y≠0):
 ((k:ℝ)+k*y)*eval y (lift a b k p).2=eval y (lift a b k p).1*eval (((a:ℝ)+b*y)/(k+k*y)) p:=by
 induction p with
 |nil=>simp[lift,eval]
 |cons h t ih=>
  simp only[lift,eval_lin,eval_add,eval_scale,eval] at *
  have step (d n h s t v:ℝ)(dn:d≠0)(ih:d*t=s*v):d*(h*s+n*t)=(d*s)*(h+(n/d)*v):=by
   field_simp [dn]
   linear_combination n*ih
  exact step _ _ _ _ _ _ nz ih
def allpos(p:ZWord):Bool:=(!p.isEmpty) && (p.all (fun c=>decide (0<c)))
theorem eval_pos {p:ZWord}(hp:allpos p=true){x:ℝ}(hx:0≤x):0<eval x p:=by
 obtain ⟨a,t,rfl⟩:=List.exists_cons_of_ne_nil (show p≠[] by intro e;subst p;contradiction)
 simp only[allpos,List.isEmpty_cons,Bool.not_false,Bool.true_and,List.all_cons,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at hp
 have h(z:ZWord)(hz:∀i∈z, (0:ℤ) < i):0≤eval x z:=by
  induction z with
  |nil=>rfl
  |cons h t ih=>simp only[eval];exact add_nonneg (by exact_mod_cast (hz h List.mem_cons_self).le) (mul_nonneg hx (ih fun i hi=>hz i (List.mem_cons_of_mem _ hi)))
 exact add_pos_of_pos_of_nonneg (by exact_mod_cast hp.1) (mul_nonneg hx (h t hp.2))
theorem inside {p:ZWord}{a b k:ℤ}(kp:0<k)(hp:allpos (lift a b k p).2=true){x:ℝ}
  (lo:(a:ℝ)≤k*x)(hi:k*x<(b:ℝ)):0<eval x p:=by
 let y:ℝ:=(k*x-a)/(b-k*x)
 have yp:0≤y:=div_nonneg (by linarith) (by linarith)
 have den:0<(k:ℝ)+k*y:=add_pos_of_pos_of_nonneg (by exact_mod_cast kp) (mul_nonneg (by exact_mod_cast kp.le) yp)
 have yy:((a:ℝ)+b*y)/(k+k*y)=x:=by
  apply (div_eq_iff den.ne').mpr
  have t:y*(b-k*x)=k*x-a:=div_mul_cancel₀ _ (by linarith)
  linarith only[t]
 have v:=lift_value (a:=a) (b:=b) (k:=k) p y den.ne'
 rw[yy,lift_den] at v
 exact pos_of_mul_pos_right (v ▸ mul_pos den (eval_pos hp yp)) (pow_nonneg den.le _)
#print axioms inside
end SphericalDesigns.Mask
