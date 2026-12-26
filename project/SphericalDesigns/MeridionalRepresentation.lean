import SphericalDesigns.MeridionalSpan
import SphericalDesigns.MeridionalVanishing
import SphericalDesigns.MeridionalBudget
namespace SphericalDesigns.Construction.MeridianFourier
open Real Set MeasureTheory Finset SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 600000
lemma deriv_phi (b:Bool)(j:ℕ)(x:ℝ): HasDerivAt (phi b j)
    (((if b then 1 else -1)*(j:ℝ))*phi (!b) j x) x:=by
  cases b
  · convert (hasDerivAt_cos ((j:ℝ)*x)).comp x ((hasDerivAt_id x).const_mul (j:ℝ)) using 1 <;> simp[phi,wave] <;> ring
  · convert (hasDerivAt_sin ((j:ℝ)*x)).comp x ((hasDerivAt_id x).const_mul (j:ℝ)) using 1 <;> simp[phi,wave] <;> ring
theorem derivative_span {f:ℝ→ℝ}{b:Bool}{n:ℕ}(h:f∈trigSpan b n):deriv f∈trigSpan (!b) n:=by
  obtain ⟨c,rfl⟩:=(Submodule.mem_span_range_iff_exists_fun ℝ).1 h
  let w:=fun j:Fin (n+1)=>c j*((if b then 1 else -1)*(j.val:ℝ))
  apply (Submodule.mem_span_range_iff_exists_fun ℝ).2;refine ⟨w,?_⟩;ext x
  have d:=HasDerivAt.fun_sum (u:=Finset.univ) (fun j _=>(deriv_phi b (j:Fin (n+1)).val x).const_mul (c j))
  have fe:(∑j:Fin (n+1),c j • phi b j.val)=(fun y=>∑j:Fin (n+1),c j*phi b j.val y):=by
    funext y;rw[Finset.sum_apply];rfl
  rw[←fe] at d
  rw[d.deriv,Finset.sum_apply];apply sum_congr rfl;intro j _;simp only[Pi.smul_apply,smul_eq_mul,w];ring

theorem physical_representation {f:ℝ→ℝ}{b:Bool}{n L:ℕ}(h:f∈trigSpan b n)(lt:n<L):
    ∃A:ℕ→ℝ,(b=true → A 0=0) ∧ (fun y:ℝ=>f (y/L))=profile b L L A:=by
  obtain ⟨c,he⟩:=(Submodule.mem_span_range_iff_exists_fun ℝ).1 h
  let A:=fun k:ℕ=>if a:k<n+1 then (if b=true ∧ k=0 then 0 else c ⟨k,a⟩) else 0
  refine ⟨A,?_,?_⟩
  · intro h;simp[A,h]
  · ext y;rw[←he];simp only[Finset.sum_apply,Pi.smul_apply,smul_eq_mul,profile]
    have inside:((∑j:Fin (n+1),c j*phi b j.val (y/L)))=
      ∑j∈Finset.range (n+1),A j*wave b (((j:ℝ)/L)*y):=by
      rw[←Fin.sum_univ_eq_sum_range];apply sum_congr rfl;intro j _
      dsimp[phi];push_cast;rw[show (j.val:ℝ)*(y/L)=(j.val/L)*y by ring]
      simp only[A,dif_pos j.isLt];split
      · rename_i hh;rw[hh.1,hh.2];simp[wave]
      · rfl
    rw[inside];apply Finset.sum_subset (Finset.range_mono lt) ;intro j hj hj'
    have ne:¬j<n+1:=by simpa using hj'
    simp[A,ne]

/-- Genuine smooth east vector: at the poles the quotient by sin θ may only
be interpreted via its continuation; all sampled ring locations are nonpolar. -/
theorem east_in_band (m k:ℕ)(v:Fin (k+1)→ℝ):
    (fun θ:ℝ=>((m+1:ℕ):ℝ)*sin θ^m*(channelPoly (m+1) k v).eval (cos θ))∈trigSpan (sineParity m) (m+k):=by
  have h:=polynomial_profile m k (channelPoly (m+1) k v) (channel_degree ..)
  convert (trigSpan ..).smul_mem ((m+1:ℕ):ℝ) h using 1;ext θ;dsimp;ring

theorem north_in_band (m k:ℕ)(v:Fin (k+1)→ℝ):
     deriv (channel (m+1) k v)∈trigSpan (!(sineParity (m+1))) ((m+1)+k):=by
  apply derivative_span
  have h:=polynomial_profile (m+1) k (channelPoly (m+1) k v) (channel_degree ..)
  exact (show channel (m+1) k v=(fun θ=>sin θ^(m+1)*(channelPoly (m+1) k v).eval (cos θ)) from funext (channel_poly (m+1) k v)) ▸ h
end
end SphericalDesigns.Construction.MeridianFourier
