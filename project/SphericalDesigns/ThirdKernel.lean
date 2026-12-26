import SphericalDesigns.GeodesicKernel
open Polynomial
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section
/-- The second angular derivative is closed on the space of polynomials in cos θ. -/
def evenOp (p:ℝ[X]):ℝ[X]:=(1-X^2)*p.derivative.derivative-X*p.derivative
lemma d2_even (p:ℝ[X]) (s:ℝ):d2 p s=along (evenOp p) s:=by
  simp only [d2,along,evenOp,eval_sub,eval_mul,eval_one,eval_pow,eval_X]
  linear_combination p.derivative.derivative.eval (Real.cos s)*(Real.sin_sq_add_cos_sq s)
lemma d1_evenD (p:ℝ[X]) (s:ℝ) : HasDerivAt (d1 p) (along (evenOp p) s) s:=by
  rw[←d2_even];exact d1D p s

lemma tripleOp_one (p:ℝ[X]): (evenOp (evenOp (evenOp p))).eval 1 =
    -(p.derivative.eval 1+15*p.derivative.derivative.eval 1+15*p.derivative.derivative.derivative.eval 1):=by
  simp [evenOp,derivative_mul,derivative_sub,derivative_add,derivative_pow]
  <;>ring

def mixed33 (f:ℝ→ℝ→ℝ):ℝ:= deriv (deriv (deriv (fun s=>deriv (deriv (deriv (f s))) 0))) 0

lemma triple_v (a:ℝ)(p:ℝ[X])(s:ℝ):
    deriv (deriv (deriv (fun v=>a*along p (s-v)))) 0 = -a*d1 (evenOp p) s :=by
  have h0:deriv (fun v=>a*along p (s-v))=fun v=> -a*d1 p (s-v):=by
    funext v;convert (((alongD p _).comp_const_sub s v).const_mul a).deriv using 1;ring
  have h1:deriv (fun v=> -a*d1 p (s-v))=fun v=>a*along (evenOp p) (s-v):=by
    funext v;convert (((d1_evenD p _).comp_const_sub s v).const_mul (-a)).deriv using 1;ring
  rw[h0,h1]
  convert (((alongD (evenOp p) _).comp_const_sub s 0).const_mul a).deriv using 1
  simp <;> ring

lemma mixed33_kernel (a:ℝ) (p:ℝ[X]):
    mixed33 (fun s v=>a*along p (s-v)) =
    a*(p.derivative.eval 1+15*p.derivative.derivative.eval 1+
      15*p.derivative.derivative.derivative.eval 1) :=by
  unfold mixed33
  simp only [triple_v]
  rw[show deriv (fun s=> -a*d1 (evenOp p) s)=fun s=> -a*along (evenOp (evenOp p)) s by
    funext s;exact ((d1_evenD _ _).const_mul _).deriv]
  rw[show deriv (fun s=> -a*along (evenOp (evenOp p)) s)=fun s=> -a*d1 (evenOp (evenOp p)) s by
    funext s;exact ((alongD _ _).const_mul _).deriv]
  rw [((d1_evenD (evenOp (evenOp p)) 0).const_mul (-a)).deriv]
  simp [along,tripleOp_one] <;> ring

lemma cast_choose_three (n:ℕ) : (n.choose 3:ℂ)=(n:ℂ)*(n-1)*(n-2)/6 :=by
  induction n with
  | zero=>norm_num
  | succ n ih=>rw [Nat.choose_succ_succ n 2,Nat.cast_add,Nat.cast_choose_two,ih];push_cast;ring

lemma realLegendre_third (n:ℕ): (realLegendre n).derivative.derivative.derivative.eval 1 =
    (n:ℝ)*(n-1)*(n-2)*(n+1)*(n+2)*(n+3)/48:=by
  have h:=legendre_jet n 3
  rw[Nat.choose_symm_add (a:=n) (b:=3),cast_choose_three,cast_choose_three] at h
  norm_num only[Nat.factorial,Function.iterate_succ_apply',Function.iterate_zero_apply,Nat.reduceMul,Nat.cast_ofNat,Nat.cast_add] at h
  change (legendre n).derivative.derivative.derivative.eval 1=_ at h
  rw [←map_realLegendre,derivative_map,derivative_map,derivative_map,evalOne_real_map] at h
  apply Complex.ofReal_injective;push_cast;rw[h];ring

/-- Explicit exact sixth derivative. No rotation-operator oracle needed. -/
theorem kernel_third_bounded (n:ℕ):
    mixed33 (fun s v=>(2*(n:ℝ)+1)*along (realLegendre n) (s-v)) ≤
    (n:ℝ)^2*((2*(n:ℝ)+1)*(n*(n+1))*(3*(n*(n+1))-2)/8):=by
  rw[mixed33_kernel,realLegendre_first,realLegendre_second,realLegendre_third]
  rcases (show n=0 ∨ n=1 ∨ n=2 ∨ 3≤n by omega) with rfl|rfl|rfl|hn
  all_goals try norm_num
  have h:(3:ℝ)≤n:=by exact_mod_cast hn
  have a:0≤(n:ℝ)^2-n-4:=by nlinarith [mul_nonneg (sub_nonneg.mpr h) (show (0:ℝ)≤n+2 by positivity)]
  have b:=mul_nonneg (show 0≤(2*(n:ℝ)+1)*n*(n-2)*(n-1)*(n+1) by
      exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)) (by linarith)) (by linarith)) a
  linarith only [b]
end
end SphericalDesigns.Polar
