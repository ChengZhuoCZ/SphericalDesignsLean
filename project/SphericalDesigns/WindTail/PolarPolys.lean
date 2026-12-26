import SphericalDesigns.WindTail.ScalarJets
import Mathlib.Analysis.Calculus.Deriv.Polynomial
namespace SphericalDesigns.Mask.Tail
open Real Finset SphericalDesigns.Polar Polynomial
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 800000
def northPolynomial(m:ℕ)(q:ℝ[X]):ℝ[X]:=C (m:ℝ)*X*q-(1-X^2)*q.derivative
lemma north_degree {k:ℕ}(q:ℝ[X])(deg:q.natDegree≤k)(m:ℕ):(northPolynomial m q).natDegree≤k+1:=by
 have t:(1-X^2:ℝ[X]).natDegree≤2:=((natDegree_sub_le ..).trans (by simp))
 apply (natDegree_sub_le ..).trans;apply max_le
 · have a: (C (m:ℝ)*X:ℝ[X]).natDegree≤1:=by simpa using (natDegree_mul_le (p:=C (m:ℝ)) (q:=X))
   have b:=natDegree_mul_le (p:=C (m:ℝ)*X) (q:=q);omega
 · by_cases q0:q.natDegree=0
   · simp[derivative_of_natDegree_zero q0]
   · have a:=natDegree_derivative_le q;have b:=natDegree_mul_le (p:=1-X^2) (q:=q.derivative);omega
lemma polar_polynomials (r k:ℕ)(a:Fin (k+1)→ℝ)(θ:ℝ):
 let p:=channelPoly (r+2) k a
 Nsum r k a θ=sin θ^(r+1)*(northPolynomial (r+2) p).eval (cos θ) ∧
 Esum r k a θ=sin θ^(r+1)*(C (r+2:ℝ)*p).eval (cos θ):=by
 let p:=channelPoly (r+2) k a
 have w:=channel_poly (r+2) k a
 have z:=((hasDerivAt_sin θ).pow (r+2)).mul ((p.hasDerivAt (cos θ)).comp θ (hasDerivAt_cos θ))
 have eq:channel (r+2) k a=(fun s:ℝ=>sin s^(r+2)*(fun s:ℝ=>p.eval (cos s)) s):=funext w
 dsimp only
 change (∑i,a i*northCol (r+2) i θ)=_ ∧ (∑i,a i*eastCol (r+2) i θ)=_
 constructor
 · rw[←(channel_north (r+2) k a θ).deriv,eq]
   change deriv (sin^(r+2)*((fun x:ℝ=>p.eval x)∘cos)) θ=sin θ^(r+1)*(northPolynomial (r+2) p).eval (cos θ)
   rw[z.deriv]
   simp only[Pi.pow_apply,northPolynomial,Polynomial.eval_sub,Polynomial.eval_mul,Polynomial.eval_X,Polynomial.eval_C,Polynomial.eval_one,Polynomial.eval_pow,Nat.cast_add,Nat.cast_ofNat,
    Nat.reduceSubDiff,show r+2-1=r+1 by omega,Function.comp_apply]
   rw[show 1-cos θ^2=sin θ^2 by linarith only[sin_sq_add_cos_sq θ]]
   rw[show r+2=r+1+1 by omega,pow_succ (sin θ) (r+1)]
   push_cast;ring
 · rw[channel_east,w]
   try simp only[Polynomial.eval_mul,Polynomial.eval_C]
   by_cases z:sin θ=0
   · simp[z,zero_pow (by omega:r+1≠0)]
   · rw[show r+2=r+1+1 by omega,pow_succ (sin θ) (r+1)]
     push_cast;field_simp;ring
#print axioms polar_polynomials
end
end SphericalDesigns.Mask.Tail
