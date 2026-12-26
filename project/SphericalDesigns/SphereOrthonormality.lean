import SphericalDesigns.RadialNormalization
import SphericalDesigns.HarmonicResidual
open Polynomial Finset MeasureTheory
open scoped ComplexConjugate Polynomial Interval BigOperators
namespace SphericalDesigns.Polar
noncomputable section

lemma radInn_degree_ne (m n k:ℕ) (hn:m≤n) (hk:m≤k) (ne:n≠k) :radInn m n k=0:=by
  cases n with
  | zero =>
    have e:m=0:=by omega
    subst m;cases k with
    | zero => contradiction
    | succ k =>rw[radInn_comm];exact radInn_zero_succ k
  | succ n =>
    cases k with
    | zero =>have e:m=0:=by omega
             subst m; exact radInn_zero_succ n
    | succ k=>exact radInn_distinct m n k (by omega)

lemma plus_minus_val (p:Sphere2):plus p*minus p=1-(coord 2 p)^2:=by
  exact congrArg (fun q:C(Sphere2,ℂ)=>q p) plus_minus

def radPoly (m n k:ℕ):ℂ[X]:=(1-X^2)^m*legD m n*legD m k
lemma radPoly_eval (m n k:ℕ)(x:ℝ): (radPoly m n k).eval (x:ℂ)=(radProd m n k x:ℂ):=by
  simp only [radPoly,eval_mul,eval_pow,eval_sub,eval_one,eval_X,radProd,W]
  push_cast
  rw[rawWave_complex,rawWave_complex]

/-- Same Fourier order: the latitude marginal is the genuine uniform dz/2. -/
theorem same_order_pairing (m k j:ℕ):
   (∫ p:Sphere2, modeFun true m k p*conj (modeFun true m j p) ∂normalizedArea)
     =(radInn m (m+k) (m+j):ℂ)/2:=by
  have e (p:Sphere2):modeFun true m k p*conj (modeFun true m j p)=
          (radPoly m (m+k) (m+j)).eval (coordinate 2 p:ℂ):=by
    rw[conjugate_positive_mode,mode_xy,mode_xy,radPoly_eval]
    simp only [if_true,if_false,radProd,W,Complex.ofReal_mul,Complex.ofReal_pow,Complex.ofReal_sub,Complex.ofReal_one]
    change plus p^m*_*(minus p^m*_)=((1-(coord 2 p)^2)^m*_)*_
    rw [←plus_minus_val,mul_pow];ring
  simp_rw[e,integral_polynomial_z,radPoly_eval,intervalIntegral.integral_ofReal]
  rfl

/-- Angular cancellation also holds for *unequal* orders of actual harmonics;
radial polynomials may otherwise be arbitrary. -/
theorem unequal_order_pairing (m k n j:ℕ)(h:m≠n):
  (∫ p:Sphere2, modeFun true m k p*conj (modeFun true n j p) ∂normalizedArea)=0:=by
  let f:=fun z:ℂ=>(1-z^2)^(min m n)*(legD m (m+k)).eval z*(legD n (n+j)).eval z
  rcases lt_or_gt_of_ne h with l|g
  · have e (p:Sphere2):modeFun true m k p*conj (modeFun true n j p)=(minus p)^(n-m)*f (coord 2 p):=by
      rw[conjugate_positive_mode,mode_xy,mode_xy]
      simp only [Bool.false_eq_true,if_true,if_false,f,min_eq_left l.le,←plus_minus_val,mul_pow]
      have a:minus p^n=minus p^m*minus p^(n-m):=by rw[←pow_add,Nat.add_sub_of_le l.le]
      rw[a,rawWave_complex,rawWave_complex];dsimp only [coord,ContinuousMap.coe_mk];ring
    simp_rw [e];exact longitude_minus_zero _ (by omega) f
  · have e (p:Sphere2):modeFun true m k p*conj (modeFun true n j p)=(plus p)^(m-n)*f (coord 2 p):=by
      rw[conjugate_positive_mode,mode_xy,mode_xy]
      simp only [Bool.false_eq_true,if_true,if_false,f,min_eq_right g.le,←plus_minus_val,mul_pow]
      have a:plus p^m=plus p^n*plus p^(m-n):=by rw[←pow_add,Nat.add_sub_of_le g.le]
      rw[a,rawWave_complex,rawWave_complex];dsimp only [coord,ContinuousMap.coe_mk];ring
    simp_rw [e];exact longitude_plus_zero _ (by omega) f

def normMode (m k:ℕ)(p:Sphere2):ℂ:=(waveNorm m k:ℂ)*modeFun true m k p

/-- Orthonormality of the manuscript's normalized complex associated-Legendre modes
on the actual probability sphere, not an abstract postulated basis. -/
theorem normMode_pair (m k n j:ℕ):
  (∫ p:Sphere2, normMode m k p*conj (normMode n j p) ∂normalizedArea)=
    if m=n ∧ k=j then 1 else 0 :=by
  have e (p:Sphere2):normMode m k p*conj (normMode n j p)=
       ((waveNorm m k:ℂ)*(waveNorm n j:ℂ))*(modeFun true m k p*conj (modeFun true n j p)):=by
    simp only [normMode,map_mul,Complex.conj_ofReal];ring
  simp_rw[e,integral_const_mul]
  by_cases mn:m=n
  · subst n
    rw[same_order_pairing]
    by_cases kk:k=j
    · subst j;simp only[true_and,if_true];norm_cast
      have h:=normalized_radialL2 m k
      nlinarith only[h]
    · simp [kk,radInn_degree_ne m (m+k) (m+j) (by omega) (by omega) (by omega)]
  · simp [mn,unequal_order_pairing m k n j mn]
end
end SphericalDesigns.Polar
