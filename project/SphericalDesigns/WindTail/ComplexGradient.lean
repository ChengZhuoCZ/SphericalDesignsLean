import SphericalDesigns.WindTail.Signal
namespace SphericalDesigns.Mask.Tail
open Real Finset SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 900000
def weightedWave {n:ℕ}(w:Fin n→ℂ)(f:Fin n→ℝ):ℂ:=∑i,w i*(f i:ℂ)
lemma weighted_parts{n:ℕ}(w:Fin n→ℂ)(f:Fin n→ℝ):
 (weightedWave w f).re=∑i,(w i).re*f i ∧ (weightedWave w f).im=∑i,(w i).im*f i:=by
 simp[weightedWave,Complex.mul_re,Complex.mul_im]
def complexDensity(m k:ℕ)(w:Fin (k+1)→ℂ)(x:ℝ):ℝ:=
 gradDensity m k (fun i=>(w i).re) x+gradDensity m k (fun i=>(w i).im) x
lemma mixed_orthogonality(m k:ℕ)(w:Fin (k+1)→ℂ):
 (∫x:ℝ in -1..1,complexDensity m k w x)=2*(∑i,Complex.normSq (w i)):=by
 unfold complexDensity
 rw[intervalIntegral.integral_add ((gradDensity_cont ..).intervalIntegrable _ _) ((gradDensity_cont ..).intervalIntegrable _ _),
    gradient_energy,gradient_energy]
 simp only[Complex.normSq_apply,←sq,sum_add_distrib,mul_add]
/-- (8) for one actual complex signed order: no separate hypothesis on the two tangent directions. -/
theorem equation_eight {m k L:ℕ}(hm:1≤m)(top:m+1+k<L)(w:Fin (k+1)→ℂ)
 {θ u v:ℝ}(up:0<u)(vp:0≤v)(hs:sin θ≠0)(cone:u*L*|sin θ|≤ ↑(m+1)):
 (Complex.normSq (weightedWave w (fun i=>northCol (m+1) i θ))+
  Complex.normSq (weightedWave w (fun i=>eastCol (m+1) i θ)))/(L:ℝ)^2≤
 (3*(∫z:ℝ in -1..1,complexDensity m k w z))*exp (2*(v-((m+1:ℕ):ℝ)*(v-sinh v/u))):=by
 have re:=equation_eight_real hm top (fun i=>(w i).re) up vp hs cone
 have im:=equation_eight_real hm top (fun i=>(w i).im) up vp hs cone
 rw[gradDensity_eval _ _ _ _ hs] at re im
 simp only[complexDensity,intervalIntegral.integral_add ((gradDensity_cont ..).intervalIntegrable _ _) ((gradDensity_cont ..).intervalIntegrable _ _),
  Complex.normSq_apply,(weighted_parts _ _).1,(weighted_parts _ _).2,←sq]
 simp only [add_div,mul_add,add_mul] at re im ⊢
 linarith only[re,im]
#print axioms equation_eight
end
end SphericalDesigns.Mask.Tail
