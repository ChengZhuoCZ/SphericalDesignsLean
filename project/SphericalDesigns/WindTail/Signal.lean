import SphericalDesigns.WindTail.Actual
import SphericalDesigns.BandNorm
namespace SphericalDesigns.Mask.Tail
open Real Finset SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 900000
lemma degree_sum (m k:ℕ): (∑i:Fin (k+1),(2*((m:ℝ)+i.val)+1))=(k+1:ℝ)*(2*m+k+1):=by
 induction k generalizing m with
 | zero => simp
 | succ k ih =>
   rw[Fin.sum_univ_succ]
   simp only[Fin.val_zero,Fin.val_succ,Nat.cast_zero,Nat.cast_add_one,add_zero]
   have E:=ih (m+1)
   push_cast at E
   simp only[show ∀r:ℝ,(m:ℝ)+(r+1)=((m:ℝ)+1)+r by intro;ring,E];ring
lemma band_mass (m k L:ℕ)(top:m+k<L):
 (∑i:Fin (k+1),(2*((m:ℝ)+i.val)+1))≤(L:ℝ)^2:=by
 rw[degree_sum]
 have h:(m:ℝ)+k+1≤L:=by exact_mod_cast top
 have p:0≤(m:ℝ)+k+1:=by positivity
 nlinarith only[sq_nonneg (m:ℝ),(sq_le_sq₀ p (Nat.cast_nonneg L)).mpr h]
/-- Manuscript (8) for any finite native real mode. Both physical gradient
components are measured together and D is the genuine continuous gradient integral. -/
theorem equation_eight_real {m k L:ℕ}(hm:1≤m)(top:m+1+k<L)(w:Fin (k+1)→ℝ)
 {θ u v:ℝ}(up:0<u)(vp:0≤v)(hs:sin θ≠0)(cone:u*L*|sin θ|≤ ↑(m+1)):
 gradDensity m k w (cos θ)/(L:ℝ)^2≤
 (3*(∫z:ℝ in -1..1,gradDensity m k w z))*exp (2*(v-((m+1:ℕ):ℝ)*(v-sinh v/u))):=by
 let E:=exp (2*(v-((m+1:ℕ):ℝ)*(v-sinh v/u)))
 let W:=∑i,(w i)^2
 let n:=fun i:Fin (k+1)=>northCol (m+1) i θ
 let e:=fun i:Fin (k+1)=>eastCol (m+1) i θ
 have row (i:Fin (k+1)): (n i)^2+(e i)^2≤(2*((↑(m+1):ℝ)+i.val)+1)*(6*E):=by
  have a:=two_gradients (n:=m+i.val) (m:=m+1) (k:=i.val) (L:=L) (by omega) (by omega) (by omega) up vp hs cone
  simpa only[mul_assoc,n,e,E] using a
 have D0:=sum_le_sum (fun i (_:i∈univ)=>row i)
 rw[sum_add_distrib,←sum_mul] at D0
 have bnd:= D0.trans (mul_le_mul_of_nonneg_right (band_mass (m+1) k L top) (by dsimp[E];positivity))
 have w0:0≤W:=sum_nonneg (fun _ _=>sq_nonneg _)
 have north:=sum_mul_sq_le_sq_mul_sq univ w n
 have east:=sum_mul_sq_le_sq_mul_sq univ w e
 have e0:=add_le_add north east
 rw[←mul_add] at e0
 have z:=e0.trans (mul_le_mul_of_nonneg_left bnd w0)
 rw[gradient_energy,gradDensity_eval _ _ _ _ hs]
 apply (div_le_iff₀ (sq_pos_of_pos (show 0<(L:ℝ) by exact_mod_cast (by omega:0<L)))).mpr
 dsimp[n,e,E,W] at z;linarith only[z]
#print axioms equation_eight_real
end
end SphericalDesigns.Mask.Tail
