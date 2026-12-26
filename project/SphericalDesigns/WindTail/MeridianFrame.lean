import SphericalDesigns.WindTail.NativeWindow
import SphericalDesigns.WindTail.PhysicalScalarCap
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1100000
/-- The original, signed, *retained* longitudinal four-coordinate
minorant. The excluded real longitude budgets have not been subtracted. -/
theorem retained_true_coercivity {r k L n:ℕ}(large:950≤L)(top:r+2+k<L)(high:310≤r+2)(lm:L<2*n+1)
 (al:661/1250≤((2*n+1:ℕ):ℝ)/L/2)(ah:((2*n+1:ℕ):ℝ)/L≤1060/1000)
 (w:Fin (k+1)→ℂ)(z s:Shift (2*n+1))(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 let M:=2*n+1; let A:=actualSite L z s false;let B:=actualSite L z s true;let C:=centerAt L M
 (1919/10^6)*nativeEnergy (r+1) k w ≤ mesh L M*∑j∈kept r L M,sourceFour r k L w (C j) (A j) (B j):=by
 intro M A B C
 let J:=kept r L M;let V:=gDensity r k L w;let D:=nativeEnergy (r+1) k w;let h:=mesh L M;let shift:ℝ:=3/4*h
 let E:=fun j=>wScale L (C j)/50*(V (A j)+V (B j))
 let S:=activeRings n;let V0:=∫y in (0:ℝ)..π*L,ramp (π*L) y*wScale L y*V y
 let F:=∫y in (0:ℝ)..π*L,physicalFour (r+2) L (nativePsi (r+2) k L w) y
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have low:1057/1000≤((M:ℝ)/L):=by linarith only[al]
 have bounds:=real_mesh (by omega:0<L) lm low ah
 have sub:J⊆S:=by
   intro j hj;have Q:=retained_level lp high bounds.2 hj
   exact mem_filter.mpr ⟨(mem_filter.mp hj).1,Q⟩
 have info(j:ℕ)(hj:j∈S\J):j<M ∧ j<n ∧ |wScale L (C j)|≤((r:ℝ)+2)/(144/125):=by
   obtain ⟨ins,out⟩:=mem_sdiff.mp hj
   obtain ⟨rg,ac⟩:=mem_filter.mp ins
   have jm:=mem_range.mp rg;have jn:=ac.1
   have pos:=((physical_centers lp j jm).2.1).mpr jn
   refine ⟨jm,jn,?_⟩;rw[abs_of_pos pos];apply le_of_not_ge
   intro aa;exact out (mem_filter.mpr ⟨rg,aa⟩)
 have cap:=omitted_physical_scalar top high w bounds.1 bounds.2 (S\J) A B
   (fun j hj=>let t:=info j hj;⟨(center_interval t.1 (le_trans (by norm_num) bounds.1)).1,(physical_centers lp j t.1).1.mp t.2.1⟩)
   (fun j hj=>(info j hj).2.2)
   (fun j hj=>by have H:=site_gap L z s hz hs false j (info j hj).1;have I:=site_gap L z s hz hs true j (info j hj).1;
                 exact ⟨H.trans (by norm_num),I.trans (by norm_num)⟩)
 change h*∑j∈S\J,E j≤3/10^6*D at cap
 have split:(∑j∈S\J,E j)+(∑j∈J,E j)=∑j∈S,E j:=sum_sdiff sub
 have eR:ringScalar L n z s V=50*∑j∈S,E j:=by
  unfold ringScalar;rw[mul_sum];apply sum_congr rfl;intro j _;dsimp[E,C,A,B];ring
 have q:=native_scalar_window large top high lm al ah w z s hz hs
 change 21/10000*V0≤h/50*ringScalar L n z s V+1/1000000*D at q
 rw[eR,←split] at q
 have grid:=true_high_frame top high lm low ah w z s hz hs
 change 21/10000*F+h*(∑j∈J,E j)≤h*(∑j∈J,sourceFour r k L w (C j) (A j) (B j))+5/10^5*D at grid
 have c:=continuous_source top high w
 change 94/100*(1-4*(27/10^8))*D≤F+V0 at c
 have D0:0≤D:=enPos ..
 change _≤h*(∑j∈J,sourceFour r k L w (C j) (A j) (B j))
 linarith only[q,grid,cap,c,D0]
#print axioms retained_true_coercivity
end
end SphericalDesigns.Mask.Tail
