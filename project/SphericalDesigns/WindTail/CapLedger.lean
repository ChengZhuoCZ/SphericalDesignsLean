import SphericalDesigns.WindTail.MeridianFrame
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1100000
/-- Both centres remain in the open positive hemisphere parametrization even
at the very first or last group. This does not require reflection symmetry. -/
lemma moved_nonpolar {L n j:ℕ}(lp:0<(L:ℝ))(hj:j<n)(h:592/100≤mesh L (2*n+1))
 {y:ℝ}(disp:|y-centerAt L (2*n+1) j|≤9/10):sin (y/L)≠0:=by
 let W:=mesh L (2*n+1);let c:=centerAt L (2*n+1) j
 have mp:0<((2*n+1:ℕ):ℝ):=by positivity
 have mid:((n:ℝ)+1/2)*W=π*L:=by dsimp[W,mesh,Tperiod];push_cast;field_simp
 have ce:c=((j:ℝ)+3/4)*W:=by dsimp[c,centerAt,W];ring
 have rw0:0≤(j:ℝ)*W:=mul_nonneg (Nat.cast_nonneg _) (by linarith only[h]:0≤W)
 have e:((j:ℝ)+1)≤(n:ℝ):=by exact_mod_cast hj
 have up:=mul_le_mul_of_nonneg_right e (show 0≤W by linarith only[h])
 change |y-c|≤_ at disp
 obtain ⟨a,b⟩:=abs_le.mp disp
 exact (sin_pos_of_pos_of_lt_pi (div_pos (by linarith only[a,ce,rw0,h]:0<y) lp) ((div_lt_iff₀ lp).2 (by linarith only[b,ce,up,mid,h]))).ne'
def sitePenalty(m wc:ℝ):ℝ:=if |wc|≤m/(6/5) then 100*(m/13)^2 else 4
/-- The two distinct cap rates on the *original* north and east derivatives.
The constant is per unit actual polygon population. -/
theorem priced_cap_site {r k L n j:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ)
 (hj:j<n)(hl:592/100≤mesh L (2*n+1)){y:ℝ}(d:|y-centerAt L (2*n+1) j|≤9/10)
 (cap:|wScale L (centerAt L (2*n+1) j)|≤((r:ℝ)+2)/(144/125)):
 ((r:ℝ)+2)^2*(sitePenalty (r+2) (wScale L (centerAt L (2*n+1) j))*modePoint (m:=r+1) L (y/L) w)
 ≤(108/10^8)*nativeEnergy (r+1) k w:=by
 let m:ℝ:=(r:ℝ)+2;let e:=nativeEnergy (r+1) k w;let f:=modePoint (m:=r+1) L (y/L) w
 have mh:310≤m:=by dsimp[m];exact_mod_cast high
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have nsp:=moved_nonpolar lp hj hl d
 have natM:((r+1+1:ℕ):ℝ)=m:=by dsimp[m];push_cast;ring
 have ep:0≤e:=enPos ..;let wc:=wScale L (centerAt L (2*n+1) j)
 change m^2*(sitePenalty m wc*f)≤(108/10^8)*e
 by_cases deep:|wc|≤m/(6/5)
 · rw[sitePenalty,if_pos deep]
   have t:=displaced_deep_cap lp mh d deep
   have g:=actual_far (m:=r+1) high top w nsp (t.trans_eq natM.symm)
   rw[natM] at g
   change m^4*f≤3/10^7*e at g
   linarith only[g,ep]
 · rw[sitePenalty,if_neg deep]
   have t:=displaced_near_cap lp mh d cap
   have g:=actual_near (m:=r+1) high top w nsp (t.trans_eq natM.symm)
   rw[natM] at g
   change m^2*f≤27/10^8*e at g
   linarith only[g]
/-- Nominal sphere mass bounds plus the paper's integer rounding policy.
The individual integer masses can be non-symmetric. -/
theorem cap_population {L m c h:ℝ}(lp:0<L)(mh:310≤m)(hl:592/100≤h)(hu:h≤6)
 (s:Finset ℕ)(pop:ℕ→ℕ)
 (inside:∀j∈s,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤π*L)
 (cap:∀j∈s,|wScale L ((j:ℝ)*h+c)|≤m/(144/125))
 (massUpper:∀j∈s,pop j≤400 ∨ (pop j:ℝ)≤2*L*sin (h/(4*L))*wScale L ((j:ℝ)*h+c)+11/2):
 (∑j∈s,2*(pop j:ℝ))≤6*m^2:=by
 have count:=pole_count lp mh hl s inside cap
 have hpos:0≤h:=by linarith
 have sp := Real.sin_le (show 0 ≤ h / (4 * L) by positivity)
 have sc:2*L*sin (h/(4*L))≤h/2:=by
  calc _≤2*L*(h/(4*L)):=mul_le_mul_of_nonneg_left sp (by positivity)
       _=h/2:=by field_simp;ring
 have row(j:ℕ)(hj:j∈s):2*(pop j:ℝ)≤12*m:=by
  rcases massUpper j hj with sm|sm
  · have t:(pop j:ℝ)≤400:=by exact_mod_cast sm
    linarith only[t,mh]
  · have t:=inside j hj
    have w0:0≤wScale L ((j:ℝ)*h+c):=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg t.1 lp.le) ((div_le_iff₀ lp).2 t.2))
    have x:=(mul_le_mul_of_nonneg_right sc w0).trans (mul_le_mul_of_nonneg_right (show h/2≤3 by linarith only[hu]) w0)
    have y:=(le_abs_self _).trans (cap j hj)
    linarith only[x,y,sm,mh]
 have A:=sum_le_sum row
 rw[sum_const,nsmul_eq_mul] at A
 have B:=mul_le_mul_of_nonneg_right count.le (show 0≤12*m by linarith only[mh])
 have z:=sq_nonneg m
 linarith only[A,B,z]
#print axioms priced_cap_site
#print axioms cap_population
end
end SphericalDesigns.Mask.Tail
