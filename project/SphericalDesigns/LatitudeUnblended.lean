import SphericalDesigns.MultiplierJets
import SphericalDesigns.LatitudeFrequencyBlend
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Finset Complex
noncomputable section
set_option maxHeartbeats 1300000
def mixJ (a b:ℂ)(f g:Jets)(j:ℕ)(x:ℝ):ℂ:=a*f j x+b*g j x
lemma mix_chain (a b:ℂ){f g:Jets}(hf:chain f)(hg:chain g):chain (mixJ a b f g):=by
  intro j x;exact ((hf j x).const_mul a).add ((hg j x).const_mul b)
lemma mix_norm (a b:ℂ)(f g:Jets)(j:ℕ)(x:ℝ):
    ‖mixJ a b f g j x‖≤‖a‖*‖f j x‖+‖b‖*‖g j x‖:=by
  unfold mixJ;simpa only[norm_mul] using norm_add_le (a*f j x) (b*g j x)
def quarter (s:Bool):ℂ × ℂ:=if s then (-I/2,I/2) else (1/2,1/2)
def trigProd (s:Bool)(n:ℕ)(a y w:ℝ):Jets:=
   mixJ (quarter s).1 (quarter s).2
    (prodJet (monomialJet n ((a:ℂ)*I) y) (exponentialJet (a/2) w))
    (prodJet (monomialJet n ((a:ℂ)*I) y) (exponentialJet (-(a/2)) w))
lemma trig_chain (s:Bool)(n:ℕ)(a y w:ℝ):chain (trigProd s n a y w):=
   mix_chain _ _ (prod_chain (monomial_chain _ _ _) (exponential_chain _ _)) (prod_chain (monomial_chain _ _ _) (exponential_chain _ _))
lemma quarter_norm (s:Bool):‖(quarter s).1‖=1/2 ∧ ‖(quarter s).2‖=1/2:=by
  cases s <;>norm_num[quarter,norm_div]
lemma trig_norm (s:Bool)(n j:ℕ){a x y w:ℝ}(a0:0≤a)(a1:a≤106/100)(xy:|x-y|≤105/100):
    ‖trigProd s n a y w j x‖≤(114/100:ℝ)^n*((n:ℝ)+1)^j:=by
  have p:=poly_phase_estimate n j (w:=w) a0 a1 xy (v:=a/2) (by rw[abs_of_nonneg (by positivity)])
  have q:=poly_phase_estimate n j (w:=w) a0 a1 xy (v:=-(a/2)) (by rw[abs_neg,abs_of_nonneg (by positivity)])
  have h:=mix_norm (quarter s).1 (quarter s).2 (prodJet (monomialJet n ((a:ℂ)*I) y) (exponentialJet (a/2) w))
    (prodJet (monomialJet n ((a:ℂ)*I) y) (exponentialJet (-(a/2)) w)) j x
  rw[(quarter_norm s).1,(quarter_norm s).2] at h
  exact h.trans (by linarith only[p,q])
def trigFn (s:Bool)(t:ℝ):ℂ:= if s then (Real.sin t:ℂ) else (Real.cos t:ℂ)
lemma first_trig (s:Bool)(n:ℕ)(a y w x:ℝ):
  trigProd s n a y w 0 x = (((a:ℂ)*I)*((x-y:ℝ):ℂ))^n*trigFn s (a/2*(x-w)):=by
  unfold trigProd mixJ;rw[zero_prod,zero_prod];unfold exponentialJet monomialJet
  simp only[Nat.descFactorial_zero,Nat.cast_one,one_mul,Nat.sub_zero,pow_zero]
  cases s
  · simp only[quarter,Bool.false_eq_true,ite_false,trigFn,Complex.ofReal_cos,Complex.cos,neg_mul,Complex.ofReal_neg]
    rw[mul_pow];ring
  · simp only[quarter,ite_true,trigFn,Complex.ofReal_sin,Complex.sin,neg_mul,Complex.ofReal_neg]
    rw[mul_pow];ring

def basePref (s:Bool):ℂ:=if s then 1 else I/2
def atJet (s:Bool)(n:ℕ)(a:ℝ):Jets:=
   mixJ (basePref s/(Real.sin (a/2):ℂ)) (-(basePref s/(Real.sin (a/2):ℂ)))
    (trigProd s n a 0 1) (trigProd s n a 1 0)
lemma at_chain (s:Bool)(n:ℕ)(a:ℝ):chain (atJet s n a):=mix_chain _ _ (trig_chain s n a 0 1) (trig_chain s n a 1 0)
private lemma pref_norm (s:Bool):‖basePref s‖≤1:=by cases s <;>norm_num[basePref,norm_div]
theorem true_base_bound (s:Bool)(n j:ℕ){a x:ℝ}(a0:0≤a)(a1:a≤106/100)(D:1/2<Real.sin (a/2))
      (xx:|x|≤105/100)(yy:|x-1|≤105/100):
    ‖atJet s n a j x‖≤4*(114/100:ℝ)^n*((n:ℝ)+1)^j:=by
  have h:=mix_norm (basePref s/(Real.sin (a/2):ℂ)) (-(basePref s/(Real.sin (a/2):ℂ))) (trigProd s n a 0 1) (trigProd s n a 1 0) j x
  simp only[norm_neg,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (by linarith:0<Real.sin (a/2))] at h
  have c:‖basePref s‖/Real.sin (a/2)≤2:=(div_le_iff₀ (by linarith)).mpr (by linarith[pref_norm s])
  have u:=trig_norm s n j (w:=1) a0 a1 (by simpa using xx : |x-0|≤105/100)
  have v:=trig_norm s n j (w:=0) a0 a1 yy
  have ul:=mul_le_mul c u (norm_nonneg _) (by norm_num : (0:ℝ)≤2)
  have vl:=mul_le_mul c v (norm_nonneg _) (by norm_num : (0:ℝ)≤2)
  exact h.trans (by linarith only[ul,vl])
def source (n:ℕ)(u:ℝ):ℂ:= -(I*(u:ℂ))^n
def component (s:Bool)(q:ℂ × ℂ):ℂ:=if s then q.1 else q.2
/-- The controlled expressions are precisely the two manuscript rows at every
coordinate, not arbitrary trigonometric functions with the same bandwidth. -/
theorem base_ident (s:Bool)(n:ℕ)(a x:ℝ):
    atJet s n a 0 x=component s (pairAt a x (source n)):=by
  unfold atJet mixJ;rw[first_trig,first_trig];unfold pairAt twoInverse source
  have d:1/2*(a*x-(a*x-a))=a/2:=by ring
  have u:(a/2)*(x-1)=1/2*(a*x-a):=by ring
  have w:(a/2)*x=1/2*(a*x):=by ring
  cases s <;>simp only[component,basePref,trigFn,Bool.false_eq_true,ite_false,ite_true,sub_zero,d,u,w] <;>push_cast <;>ring
end
end SphericalDesigns.Construction.Latitude.Kernel
