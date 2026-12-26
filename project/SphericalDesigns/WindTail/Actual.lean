import SphericalDesigns.WindTail.Ellipse
import SphericalDesigns.WindTail.ThreeBand
namespace SphericalDesigns.Mask.Tail
open SphericalDesigns.Polar SphereCert.SpinShell Real Finset
noncomputable section
set_option maxHeartbeats 900000
lemma shell_decay {n L m:ℕ}(i:Fin (2*n+3))(hidx:i.val=n+1+m)(strong:2≤m)(ll:n+1≤L)
 {u v θ:ℝ}(up:0<u)(vp:0≤v)(hs:sin θ≠0)(co:u*L*|sin θ|≤m)
 (j:Fin (2*n+1))(hit:j∈touched i):
 (trueShell n j.val (cos θ) (sin θ))^2≤exp (2*(v-m*(v-sinh v/u))):=by
 obtain ⟨ji,ij⟩:=(touched_iff i j).mp hit
 let a:=j.val-n-1
 let b:=n-(a+1)
 have jj:j.val≤2*n:=by omega
 have n_ab:a+1+b=n:=by dsimp[a,b];omega
 have n_eq:a+b+1=n:=by omega
 have j_eq:n+(a+1)=j.val:=by dsimp[a];omega
 have ma:m≤a+2:=by dsimp[a];omega
 have lk:a<a+b+1:=by omega
 have hl:a+b+1≤L:=by omega
 have H:=three_orders (n:=a+b) (j:=a) lk hl ma θ up vp co
 rw[show a+b-a=b by omega,n_eq,positive_actual _ _ _ _ (cos_sq_add_sin_sq θ) hs,n_ab,j_eq,mul_pow] at H
 have C:(0:ℝ)<2*(n:ℝ)+1:=by positivity
 have e:2*((a+1:ℕ):ℝ)+2*(b:ℝ)+1=2*(n:ℝ)+1:=by exact_mod_cast (by omega:2*(a+1)+2*b+1=2*n+1)
 have e':2*((↑(a+1):ℝ)+b)+1=2*(n:ℝ)+1:=by linarith only[e]
 rw[e',Real.sq_sqrt C.le] at H
 exact (mul_le_mul_iff_right₀ C).mp H
lemma scale_sq (m k:ℕ)(n:ℕ)(rel:m+k=n+1):
 (sqrt (2*(m+k:ℝ)+1)*eigInv m k*((n:ℝ)+1))^2≤2*(m+k:ℝ)+1:=by
 have leu:0<(m:ℝ)+k:=by exact_mod_cast (show 0<m+k by omega)
 have h:0<((m:ℝ)+k)*((m:ℝ)+k+1):=by positivity
 have M:(m:ℝ)+k=(n:ℝ)+1:=by exact_mod_cast rel
 rw[eigInv,mul_pow,mul_pow,div_pow,Real.sq_sqrt h.le,Real.sq_sqrt (by positivity),one_pow,M]
 have hh:0<((n:ℝ)+1)*((n:ℝ)+1+1):=by positivity
 rw[←mul_div_assoc,mul_one,div_mul_eq_mul_div,div_le_iff₀ hh]
 nlinarith only [sq_nonneg (n:ℝ),Nat.cast_nonneg (α:=ℝ) n]
theorem two_gradients{n m k L:ℕ}(rel:m+k=n+1)(strong:2≤m)(ll:n+1≤L)
 {θ u v:ℝ}(up:0<u)(vp:0≤v)(hs:sin θ≠0)(co:u*L*|sin θ|≤m):
 (northCol m k θ)^2+(eastCol m k θ)^2≤
 (2*(m+k:ℝ)+1)*6*exp (2*(v-m*(v-sinh v/u))):=by
 let i:Fin (2*n+3):=⟨m+k+m,by omega⟩
 let f:=fun j:Fin (2*n+1)=>trueShell n j.val (cos θ) (sin θ)
 let E:=exp (2*(v-m*(v-sinh v/u)))
 have local_bound:∀ j∈touched i,(f j)^2≤E:=
   shell_decay i (by dsimp[i];omega) strong ll up vp hs co
 have hn:=band_sup _ (derivative_contract (cos θ) (sin θ) (cos_sq_add_sin_sq θ)) f i (exp_pos _).le local_bound
 have he:=band_sup _ east_contract f i (exp_pos _).le local_bound
 have add:(advance (Tcol (-sin θ) (cos θ)) f i)^2+(advance (liftCol eastBand) f i)^2≤6*E:=by linarith only[hn,he]
 rw[source_north n m k rel i rfl θ hs,source_east n m k rel i rfl θ hs]
 let C:=sqrt (2*(m+k:ℝ)+1)*eigInv m k*((n:ℝ)+1)
 calc
  _=C^2*((advance (Tcol (-sin θ) (cos θ)) f i)^2+(advance (liftCol eastBand) f i)^2):=by dsimp only[C,f];ring
  _≤(sqrt (2*(m+k:ℝ)+1)*eigInv m k*((n:ℝ)+1))^2*(6*E):=mul_le_mul_of_nonneg_left add (sq_nonneg _)
  _≤(2*(m+k:ℝ)+1)*(6*E):=mul_le_mul_of_nonneg_right (scale_sq m k n rel) (by positivity)
  _= _ :=by dsimp[E];ring
#print axioms two_gradients
end
end SphericalDesigns.Mask.Tail
