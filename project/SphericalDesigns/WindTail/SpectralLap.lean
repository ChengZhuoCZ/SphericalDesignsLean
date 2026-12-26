import SphericalDesigns.BandNorm
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
namespace SphericalDesigns.Mask.Tail
open Real Finset MeasureTheory SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 1100000
lemma projection_integral (f:ℝ→ℝ)(c:Continuous f):
 (∫t in (0:ℝ)..π, sin t*f (cos t))=∫x in (-1:ℝ)..1,f x:=by
 have h:=intervalIntegral.integral_comp_mul_deriv (a:=0) (b:=π) (g:=f) (f:=cos) (f':=fun t:ℝ=> -sin t)
    (fun x _=>hasDerivAt_cos x) (by fun_prop) c
 change (∫t in (0:ℝ)..π,f (cos t)* -sin t)=_ at h
 simp_rw[show ∀t,f (cos t)* -sin t= -(sin t*f (cos t)) by intro;ring] at h
 rw[intervalIntegral.integral_neg,cos_zero,cos_pi] at h
 have rev : (∫ x in (1:ℝ)..(-1),f x) = -(∫ x in (-1:ℝ)..1,f x) := by rw[←intervalIntegral.integral_symm]
 rw[rev] at h
 linarith only[h]
def basis(r i:ℕ)(t:ℝ):ℝ:=gradNorm r i*(sin t)^r*rawWave r (r+i) (cos t)
def coeff(r i:ℕ):ℝ:=spec (r+i)*gradNorm r i
lemma basis_cont(r i:ℕ):Continuous (basis r i):=by unfold basis rawWave;fun_prop
lemma lap_pair(r i j:ℕ)(pos:0<r):
 (∫t in (0:ℝ)..π,sin t*((spec (r+i)*basis r i t)*(spec (r+j)*basis r j t)))=
 if i=j then 2*spec (r+i) else 0:=by
 let C:=coeff r i*coeff r j
 have term(t:ℝ):((spec (r+i)*basis r i t)*(spec (r+j)*basis r j t))=C*radProd r (r+i) (r+j) (cos t):=by
   have S:1-(cos t)^2=(sin t)^2:=by linarith only[sin_sq_add_cos_sq t]
   simp only[basis,radProd,W,S,pow_right_comm,coeff,C];ring
 simp_rw[term,projection_integral _ (continuous_const.mul (cont_radProd ..)),intervalIntegral.integral_const_mul]
 change C*radInn r (r+i) (r+j)=_
 by_cases e:i=j
 · subst j
   rw[if_pos rfl]
   have v:=gradNorm_spec r i (by omega)
   have u:=normalized_radialL2 r i
   dsimp[C,coeff]
   linear_combination spec (r+i)*radInn r (r+i) (r+i)*v+spec (r+i)*u
 · rw[if_neg e,radInn_degree_ne r (r+i) (r+j) (by omega) (by omega) (by omega),mul_zero]
def lapSignal(r k:ℕ)(a:Fin (k+1)→ℝ)(t:ℝ):ℝ:=∑i,a i*(spec (r+i.val)*basis r i.val t)
theorem lap_squared(r k:ℕ)(a:Fin (k+1)→ℝ)(pos:0<r):
 (∫t in (0:ℝ)..π,sin t*(lapSignal r k a t)^2)=2*∑i,(a i)^2*spec (r+i.val):=by
 classical
 let term:=fun (i j:Fin (k+1))(t:ℝ)=>a i*a j*(sin t*((spec (r+i.val)*basis r i t)*(spec (r+j.val)*basis r j t)))
 have c (i j):Continuous (term i j):=by dsimp[term,basis,rawWave];fun_prop
 have e(t:ℝ):sin t*(lapSignal r k a t)^2=∑i,∑j,term i j t:=by
   simp only[lapSignal,sq,sum_mul,mul_sum,term]
   apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _;ring
 have T(i j:Fin (k+1)):(∫t in (0:ℝ)..π,term i j t)=if i=j then 2*(a i)^2*spec (r+i.val) else 0:=by
   unfold term
   rw[intervalIntegral.integral_const_mul,lap_pair _ _ _ pos]
   by_cases h:i=j
   · subst j;simp;ring
   · simp only[if_neg h,if_neg (fun eq=>h (Fin.ext eq)),mul_zero]
 simp_rw[e]
 rw[intervalIntegral.integral_finset_sum (fun i _=>(continuous_finset_sum _ (fun j _=>c i j)).intervalIntegrable _ _),mul_sum]
 apply sum_congr rfl;intro i _
 rw[intervalIntegral.integral_finset_sum (fun j _=>(c i j).intervalIntegrable _ _)]
 simp[T];ring
#print axioms lap_squared
end
end SphericalDesigns.Mask.Tail
