import SphericalDesigns.WindTail.PartitionGrid
import SphericalDesigns.WindCells.FinalComplex
namespace SphericalDesigns.Mask.Tail
open Real Finset MeasureTheory Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1600000
def sourceFour (r k L:ℕ)(w:Fin (k+1)→ℂ)(c a b:ℝ) :ℝ:=
 wScale L c*∑i:Fin 4,boundR (decide (xScale (r+2) L c<324/1000)) i*
 ‖pack2 (nativeV (m:=r+1) L (a/L) w) (nativeH (m:=r+1) L (a/L) w)
 (nativeV (m:=r+1) L (b/L) w) (nativeH (m:=r+1) L (b/L) w) i‖^2
lemma weights_norm (m L:ℝ)(f:ℝ→ℂ)(a b:ℝ):
 fourReal (fun j ch=>(betaN ch:ℝ)/1000*N ((originalCG j ch m L f a+originalCG j ch m L f b)/2)+
  (etaN ch:ℝ)/1000*N ((originalCG j ch m L f a-originalCG j ch m L f b)/2))=pairSigned m L f a b:=by
 simp only[pairSigned,fourReal,Wind.mix,Bool.false_eq_true,if_false,if_true,wSigned,η,γ,etaN,betaN,N_exact,Complex.sq_norm]
 push_cast;ring
lemma retained_row {r k L:ℕ}(high:310≤r+2)(lp:0<(L:ℝ))(w:Fin (k+1)→ℂ){c a b:ℝ}
 (center:((r:ℝ)+2)/(144/125)≤wScale L c)(da:|a-c|≤3/5)(db:|b-c|≤3/5):
 pairSigned (r+2) L (nativePsi (r+2) k L w) a b+
 wScale L c/50*(gDensity r k L w a+gDensity r k L w b)≤sourceFour r k L w c a b:=by
 let m:ℝ:=(r:ℝ)+1+1
 have hm: m=(r:ℝ)+2:=by dsimp[m];ring
 have natM: ((r+1:ℕ):ℝ)+1=m:=by dsimp[m];push_cast;ring
 have mhi:310≤m:=by rw[hm];exact_mod_cast high
 have wc:0<wScale L c:=lt_of_lt_of_le (by positivity) center
 have hi:xScale m L c≤1152/1000:=by apply (div_le_iff₀ wc).mpr;linarith only[center,hm]
 have e:=physical_complex_eleven mhi lp wc hi da db (physical_jet (m:=r+1) (L:=L) w a) (physical_jet (m:=r+1) (L:=L) w b)
 dsimp only at e
 rw[weights_norm] at e
 have R(y:ℝ):((xScale m L y:ℝ):ℂ)*nativePsi (r+2) k L w y=nativeH (m:=r+1) L (y/L) w:=by rw[←natM];exact physical_east (m:=r+1) (L:=L) w y
 rw[R a,R b] at e
 simp only[N_exact,←Complex.sq_norm,norm_mode,hm] at e
 dsimp only[sourceFour,gDensity,modeDensity]
 linarith only[e]
/-- Full physical sampled four-term frame controls the positive continuous
double-filter energy together with all the high-order B-window kept at the
actual two latitude ordinates. -/
theorem true_high_frame {r k L M:ℕ}[NeZero M](top:r+2+k<L)(high:310≤r+2)(lm:L<M)
 (al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)(w:Fin (k+1)→ℂ)
 (z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 let a:=actualSite L z s false;let b:=actualSite L z s true;let vc:=centerAt L M
 let h:=mesh L M;let f:=nativePsi (r+2) k L w;let J:=kept r L M
 21/10000*(∫y in (0:ℝ)..π*L,physicalFour (r+2) L f y)+
 h*(∑j∈J,wScale L (vc j)/50*(gDensity r k L w (a j)+gDensity r k L w (b j))) ≤
 h*(∑j∈J,sourceFour r k L w (vc j) (a j) (b j))+5/10^5*nativeEnergy (r+1) k w:=by
 dsimp only
 have K:=retained_grid top high lm al ah w z s hz hs
 have hp:0≤mesh L M:=le_trans (by norm_num) (real_mesh (by omega) lm al ah).1
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 let a:=actualSite L z s false;let b:=actualSite L z s true
 let N:=fun j=>pairSigned (r+2) L (nativePsi (r+2) k L w) (a j) (b j)
 let B:=fun j=>wScale L (centerAt L M j)/50*(gDensity r k L w (a j)+gDensity r k L w (b j))
 let C:=fun j=>sourceFour r k L w (centerAt L M j) (a j) (b j)
 have leaf(j:ℕ)(mem:j∈kept r L M):N j+B j≤C j:=by
   obtain ⟨g,h⟩:=mem_filter.mp mem;have jM:=mem_range.mp g
   exact retained_row high lp w h (site_gap L z s hz hs false j jM) (site_gap L z s hz hs true j jM)
 have bnd:=sum_le_sum leaf
 rw[sum_add_distrib] at bnd
 have lift:=mul_le_mul_of_nonneg_left bnd hp
 rw[mul_add] at lift
 change _≤mesh L M*(∑j∈kept r L M,N j)+_ at K
 change _+mesh L M*(∑j∈kept r L M,B j)≤mesh L M*(∑j∈kept r L M,C j)+_
 linarith only[K,lift]
#print axioms true_high_frame
end
end SphericalDesigns.Mask.Tail
