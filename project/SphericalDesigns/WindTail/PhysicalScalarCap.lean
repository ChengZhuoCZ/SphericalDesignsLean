import SphericalDesigns.WindTail.RetainedFrame
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1000000
lemma g_pole {r k L:ℕ}(high:310≤r+2)(w:Fin (k+1)→ℂ)(y:ℝ)(pole:sin (y/L)=0):
 gDensity r k L w y=0:=by
 let re:=fun i=>(w i).re;let im:=fun i=>(w i).im
 have g(a:Fin (k+1)→ℝ)(b:Bool):scalarProfile r k L a b y=0:=by
   simpa only[scalarProfile,iteratedDeriv_zero] using (scalar_vanishing (j:=0) high (by decide) a b y pole)
 calc _=(scalarProfile r k L re false y)^2+(scalarProfile r k L re true y)^2+
         ((scalarProfile r k L im false y)^2+(scalarProfile r k L im true y)^2):=by
          simp only[gDensity,modeDensity,real_im_energy,scalarProfile,fieldPair,
           Bool.false_eq_true,ite_false,ite_true,re,im];ring
      _=0:=by simp only[g];norm_num
lemma g_cap {r k L:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ){c y:ℝ}
 (disp:|y-c|≤9/10)(cap:|wScale L c|≤((r:ℝ)+2)/(144/125)):
 ((r:ℝ)+2)^2*gDensity r k L w y≤16*(27/10^8)*nativeEnergy (r+1) k w:=by
 let M:ℝ:=(r:ℝ)+2;have eq:((r+1+1:ℕ):ℝ)=M:=by dsimp[M];push_cast;ring
 have mp:310≤M:=by dsimp[M];exact_mod_cast high
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 by_cases pole:sin (y/L)=0
 · rw[g_pole high w y pole,mul_zero];exact mul_nonneg (by norm_num) (enPos ..)
 have wn:wScale L y≠0:=mul_ne_zero lp.ne' pole
 have near:=displaced_near_cap lp mp disp cap
 have low:287/250≤|xScale M L y|:=by
    rw[xScale,abs_div,abs_of_pos (by linarith only[mp]:0<M)]
    apply (le_div_iff₀ (abs_pos.mpr wn)).mpr
    rw[wScale,abs_mul,abs_of_pos lp];linarith only[near]
 have exactX:|xScale M L y| *(L:ℝ)*|sin (y/L)|=M:=by
    have v:(L:ℝ)*|sin (y/L)|=|wScale L y|:=by rw[wScale,abs_mul,abs_of_pos lp]
    rw[mul_assoc,v,xScale,abs_div,div_mul_cancel₀ _ (abs_ne_zero.mpr wn),abs_of_pos (by linarith only[mp])]
 have u:=(transformed_external (m:=r+1) high top w pole (abs_cos_le_one (y/L)) low (exactX.le.trans_eq eq.symm)).2
 rw[eq] at u
 simpa only[gDensity,modeDensity,M,mul_assoc] using u
/-- All original positive-half excluded physical scalar pairs together.
No assumption that a mildly displaced site is nonpolar is made. -/
theorem omitted_physical_scalar {r k L:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ)
 {c h:ℝ}(hl:592/100≤h)(hu:h≤6)(s:Finset ℕ)(a b:ℕ→ℝ)
 (inside:∀j∈s,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤π*L)
 (cap:∀j∈s,|wScale L ((j:ℝ)*h+c)|≤((r:ℝ)+2)/(144/125))
 (d:∀j∈s,|a j-((j:ℝ)*h+c)|≤9/10 ∧ |b j-((j:ℝ)*h+c)|≤9/10):
 let W:=fun j:ℕ=>wScale L ((j:ℝ)*h+c);let G:=gDensity r k L w
 h*∑j∈s,W j/50*(G (a j)+G (b j))≤3/10^6*nativeEnergy (r+1) k w:=by
 let M:ℝ:=(r:ℝ)+2;let D:=nativeEnergy (r+1) k w
 let W:=fun j:ℕ=>wScale L ((j:ℝ)*h+c);let G:=gDensity r k L w
 let K:=16*(27/10^8)*D/M^2
 have mp:310≤M:=by dsimp[M];exact_mod_cast high
 have p:0<M:=by linarith
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have K0:0≤K:=div_nonneg (mul_nonneg (by norm_num) (enPos ..)) (sq_nonneg _)
 have W0(j:ℕ)(hj:j∈s):0≤W j:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (inside j hj).1 lp.le) ((div_le_iff₀ lp).2 (inside j hj).2))
 have Wsum:=displaced_cap_weight lp mp hl hu s inside cap (fun j=>(j:ℝ)*h+c) (by intro j _;norm_num)
 have S(j:ℕ)(hj:j∈s):W j/50*(G (a j)+G (b j))≤|W j| *(2/50*K):=by
   have A:G (a j)≤K:=(le_div_iff₀ (sq_pos_of_pos p)).mpr (by rw[mul_comm _ (M^2)];exact g_cap top high w (d j hj).1 (cap j hj))
   have B:G (b j)≤K:=(le_div_iff₀ (sq_pos_of_pos p)).mpr (by rw[mul_comm _ (M^2)];exact g_cap top high w (d j hj).2 (cap j hj))
   have x:=mul_le_mul_of_nonneg_left (add_le_add A B) (W0 j hj);rw[abs_of_nonneg (W0 j hj)];linarith only[x]
 have sum:=sum_le_sum S
 rw[←sum_mul] at sum
 have A:=mul_le_mul_of_nonneg_left sum (by linarith only[hl]:0≤h)
 have B:=mul_le_mul_of_nonneg_right Wsum (show 0≤2/50*K by positivity)
 have alpha:6*M^2*(2/50*K)=6*(2/50)*(16*(27/10^8))*D:=by dsimp[K];field_simp[p.ne'] <;>ring
 dsimp only;change h*(∑j∈s,W j/50*(G (a j)+G (b j)))≤3/10^6*D
 change (h*∑j∈s,|W j|)*(2/50*K)≤_ at B
 rw[alpha] at B
 linarith only[A,B,enPos (r+1) k w]
#print axioms omitted_physical_scalar
end
end SphericalDesigns.Mask.Tail
