import SphericalDesigns.MeridionalSpan
import SphericalDesigns.WindMasks.Words
namespace SphericalDesigns.Mask
open Real SphericalDesigns.Construction.MeridianFourier
open scoped Polynomial
noncomputable section
set_option maxHeartbeats 800000
def mixed (n:ℕ):Submodule ℝ (ℝ→ℝ):=trigSpan false n ⊔ trigSpan true n
lemma each_le(b:Bool)(n:ℕ):trigSpan b n≤mixed n:=by
 cases b;exact le_sup_left;exact le_sup_right
lemma mixed_mono {n t:ℕ}(h:n≤t):mixed n≤mixed t:=sup_le ((span_mono false h).trans (each_le ..)) ((span_mono true h).trans (each_le ..))
def rawMasked(c:ℝ)(m:ℕ)(p:ZWord)(q:ℝ[X])(θ:ℝ):ℝ:=eval (c/sin θ) p*sin θ^m*q.eval (cos θ)
/-- A real polynomial in 1/sin(theta), times a sufficiently vanishing
Rodrigues polynomial. This includes the poles without a postulated extension. -/
theorem reciprocal_in_band(c:ℝ)(p:ZWord)(m k:ℕ)(q:ℝ[X])(mq:q.natDegree≤k)(mp:p.length<m):
 rawMasked c m p q ∈ mixed (m+k):=by
 induction p generalizing m with
 |nil=>
  have e:rawMasked c m [] q=0:=by funext θ;simp[rawMasked,eval]
  rw[e];exact (mixed _).zero_mem
 |cons a t ih=>
  cases m with
  |zero=>omega
  |succ m=>
   have mpos:0<m:=by simp only[List.length_cons] at mp;omega
   have a0:=each_le (sineParity (m+1)) (m+1+k) (polynomial_profile (m+1) k q mq)
   have t0:=mixed_mono (show m+k≤m+1+k by omega) (ih m (by simp only[List.length_cons] at mp;omega))
   have h:rawMasked c (m+1) (a::t) q =
    (a:ℝ) • (fun θ:ℝ=>sin θ^(m+1)*q.eval (cos θ)) + c • rawMasked c m t q:=by
    ext θ;simp only[rawMasked,eval,Pi.add_apply,Pi.smul_apply,smul_eq_mul,pow_succ]
    by_cases d:sin θ=0
    · simp[d,zero_pow (Nat.ne_of_gt mpos)]
    · field_simp[d] <;>ring
   rw[h];exact (mixed _).add_mem ((mixed _).smul_mem _ a0) ((mixed _).smul_mem _ t0)
#print axioms reciprocal_in_band
end
end SphericalDesigns.Mask
