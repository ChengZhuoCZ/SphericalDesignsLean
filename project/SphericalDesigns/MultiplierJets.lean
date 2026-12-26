import SphericalDesigns.PiecewiseFourierDecay
import Mathlib.Data.Nat.Choose.Sum
namespace SphericalDesigns.Construction.Latitude.Kernel
open Finset Complex Real
noncomputable section
set_option maxHeartbeats 1200000
abbrev Jets:=ℕ→ℝ→ℂ
def chain (f:Jets):Prop:=∀j x,HasDerivAt (f j) (f (j+1) x) x
def prodJet (f g:Jets)(j:ℕ)(x:ℝ):ℂ:=∑i∈range (j+1),(Nat.choose j i:ℂ)*(f i x*g (j-i) x)
lemma zero_prod (f g:Jets)(x:ℝ):prodJet f g 0 x=f 0 x*g 0 x:=by simp[prodJet]
theorem prod_chain {f g:Jets}(hf:chain f)(hg:chain g):chain (prodJet f g):=by
  intro j x
  have eq:prodJet f g (j+1) x=∑i∈range (j+1), (Nat.choose j i:ℂ)*
      (f (i+1) x*g (j-i) x+f i x*g (j-i+1) x):=by
    unfold prodJet;rw[Finset.sum_choose_succ_mul (fun i k=>f i x*g k x) j,←sum_add_distrib]
    apply sum_congr rfl;intro i hi
    have le:i≤j:=Nat.le_of_lt_succ (mem_range.mp hi)
    rw[show j+1-i=j-i+1 by omega];ring
  rw[eq];unfold prodJet;apply HasDerivAt.fun_sum;intro i hi
  exact ((hf i x).mul (hg (j-i) x)).const_mul _
lemma product_estimate {f g:Jets}{A B d e:ℝ}{j:ℕ}{x:ℝ}
    (Af:∀i≤j,‖f i x‖≤A*d^i)(Bg:∀i≤j,‖g i x‖≤B*e^i)
    (a:0≤A)(b:0≤B)(d0:0≤d)(e0:0≤e):
    ‖prodJet f g j x‖≤A*B*(d+e)^j:=by
  unfold prodJet;rw[add_pow,Finset.mul_sum]
  apply (norm_sum_le ..).trans;apply sum_le_sum;intro i hi
  have le:=Nat.le_of_lt_succ (mem_range.mp hi)
  rw[norm_mul,norm_mul,Complex.norm_natCast]
  have c:=mul_le_mul_of_nonneg_left (mul_le_mul (Af i le) (Bg (j-i) (Nat.sub_le ..)) (norm_nonneg _) (by positivity)) (Nat.cast_nonneg (α:=ℝ) (j.choose i))
  convert c using 1 <;>ring

/-- Exact jets for (c·(x-y))^n, including j>n where the falling factorial vanishes. -/
def monomialJet (n:ℕ)(c:ℂ)(y:ℝ)(j:ℕ)(x:ℝ):ℂ:=
   (n.descFactorial j:ℂ)*c^n*((x-y:ℝ):ℂ)^(n-j)
lemma monomial_chain (n:ℕ)(c:ℂ)(y:ℝ):chain (monomialJet n c y):=by
  intro j x
  have p:=((((hasDerivAt_id x).sub_const y).ofReal_comp.pow (n-j)).const_mul ((n.descFactorial j:ℂ)*c^n))
  convert p using 1
  unfold monomialJet;simp only[id_eq];rw[Nat.descFactorial_succ,Nat.sub_add_eq];push_cast;ring
lemma monomial_estimate (n j:ℕ){c:ℂ}{x y R:ℝ}(R0:0<R)(xy:|x-y|≤R):
    ‖monomialJet n c y j x‖≤(‖c‖*R)^n*((n:ℝ)/R)^j:=by
  by_cases le:j≤n
  · have b:(n.descFactorial j:ℝ)≤(n:ℝ)^j:=by exact_mod_cast Nat.descFactorial_le_pow n j
    unfold monomialJet;rw[norm_mul,norm_mul,norm_pow,norm_pow,Complex.norm_natCast,Complex.norm_real,Real.norm_eq_abs]
    have c0:=mul_le_mul (mul_le_mul_of_nonneg_right b (pow_nonneg (norm_nonneg c) n))
      (pow_le_pow_left₀ (abs_nonneg _) xy (n-j)) (by positivity) (by positivity)
    apply c0.trans_eq
    rw[mul_pow,div_pow]
    have hpow:R^n=R^j*R^(n-j):=by rw[←pow_add];congr 1;omega
    rw[hpow];field_simp <;> ring
  · simp only[monomialJet,Nat.descFactorial_eq_zero_iff_lt.mpr (Nat.lt_of_not_ge le),Nat.cast_zero,zero_mul,norm_zero]
    positivity

def exponentialJet (u:ℝ)(y:ℝ)(j:ℕ)(x:ℝ):ℂ:=((u:ℂ)*I)^j*Complex.exp (((u*(x-y):ℝ):ℂ)*I)
lemma exponential_chain (u y:ℝ):chain (exponentialJet u y):=by
  intro j x
  have d:=((((((hasDerivAt_id x).sub_const y).const_mul u).ofReal_comp).mul_const I).cexp).const_mul (((u:ℂ)*I)^j)
  convert d using 1;unfold exponentialJet;simp only[id_eq];push_cast;rw[pow_succ];ring
lemma exponential_estimate (u y:ℝ)(j:ℕ)(x:ℝ):‖exponentialJet u y j x‖=|u|^j:=by
  unfold exponentialJet;rw[norm_mul,norm_pow,Complex.norm_exp_ofReal_mul_I,norm_mul,Complex.norm_I,mul_one,mul_one,Complex.norm_real,Real.norm_eq_abs]

/-- Uniform in n and the number of derivatives: this is the unblended
polynomial-times-unit-exponential estimate in p.10. -/
theorem poly_phase_estimate (n j:ℕ){a x y w v:ℝ}(a0:0≤a)(a1:a≤106/100)
    (s:|x-y|≤105/100)(u:|v|≤a/2):
    ‖prodJet (monomialJet n ((a:ℂ)*I) y) (exponentialJet v w) j x‖≤
      (114/100:ℝ)^n*((n:ℝ)+1)^j:=by
  have c:‖(a:ℂ)*I‖=a:=by rw[norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg a0]
  have h:=product_estimate (f:=monomialJet n ((a:ℂ)*I) y) (g:=exponentialJet v w) (j:=j) (x:=x)
    (A:=(a*(105/100))^n) (B:=1) (d:=(n:ℝ)/(105/100)) (e:=|v|)
    (fun i _=>by simpa only[c] using monomial_estimate n i (c:=(a:ℂ)*I) (by norm_num : 0<(105/100:ℝ)) s)
    (fun i _=>by rw[exponential_estimate,one_mul])
    (by positivity) zero_le_one (by positivity) (abs_nonneg _)
  simp only[mul_one] at h;apply h.trans
  exact mul_le_mul (pow_le_pow_left₀ (by positivity) (by linarith only[a1]) n)
    (pow_le_pow_left₀ (by positivity) (by linarith [Nat.cast_nonneg (α:=ℝ) n]) j) (by positivity) (by positivity)
end
end SphericalDesigns.Construction.Latitude.Kernel
