import SphericalDesigns.WindTail.PartitionGrid
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1100000
def levelN(n j:ℕ):ℕ:=min j (n-1-j)
lemma physical_centers {n L:ℕ}(lp:0<(L:ℝ))(j:ℕ)(hj:j<2*n+1):
 let M:=2*n+1;let h:=mesh L M;let c:=centerAt L M j
 (j<n ↔ c≤π*L) ∧ (0<wScale L c ↔ j<n) ∧
 (j<n→wScale L c≤((levelN n j:ℝ)+3/4)*h):=by
 let M:=2*n+1;let h:=mesh L M;let c:=centerAt L M j
 have mp:0<(M:ℝ):=by exact_mod_cast (by dsimp[M];omega:0<M)
 have hp:0<h:=div_pos (mul_pos (mul_pos (by norm_num) pi_pos) lp) mp
 have mid:(n+1/2:ℝ)*h=π*L:=by dsimp[h,mesh,Tperiod,M];push_cast;field_simp <;>ring
 have ce:c=((j:ℝ)+3/4)*h:=by dsimp[c,centerAt,h];ring
 have pos:0<c:=by rw[ce];positivity
 have full:c<2*π*L:=by
   have u:((j+1:ℕ):ℝ)≤M:=by exact_mod_cast hj
   push_cast at u
   have MH:(M:ℝ)*h=2*π*L:=by dsimp[h,mesh,Tperiod];field_simp[mp.ne']
   rw[←MH,ce];apply mul_lt_mul_of_pos_right _ hp;linarith only[u]
 have eq:(j<n ↔ c≤π*L):=by
   rw[←mid,ce,mul_le_mul_iff_left₀ hp]
   constructor
   · intro e;have t:((j+1:ℕ):ℝ)≤n:=by exact_mod_cast e
     push_cast at t;linarith
   · intro e;by_contra! n';have t:(n:ℝ)≤j:=by exact_mod_cast n'
     linarith
 have strict(jn:j<n):c<π*L:=by
   have u:((j+1:ℕ):ℝ)≤n:=by exact_mod_cast jn
   push_cast at u;rw[←mid,ce];apply mul_lt_mul_of_pos_right _ hp;linarith only[u]
 have nonP(cw:0<wScale L c):j<n:=by
   apply eq.mpr;by_contra! bad
   have t:π<c/(L:ℝ):=(lt_div_iff₀ lp).2 bad
   have q:c/(L:ℝ)<2*π:=(div_lt_iff₀ lp).2 (by linarith only[full])
   have neg:sin (c/L)<0:=by
     have k:=sin_pos_of_pos_of_lt_pi (show 0<c/L-π by linarith only[t]) (show c/L-π<π by linarith only[q])
     rw[sin_sub_pi] at k;linarith only[k]
   exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos lp.le neg.le)) cw
 refine ⟨eq,⟨nonP,fun jn=>mul_pos lp (sin_pos_of_pos_of_lt_pi (div_pos pos lp) ((div_lt_iff₀ lp).2 (strict jn)))⟩,?_⟩
 intro jn
 have A:=absolute_weight_lip lp c 0
 have B:=absolute_weight_lip lp c (π*L)
 have pole:wScale L (π*L)=0:=by rw[wScale,mul_div_cancel_right₀ _ lp.ne',sin_pi,mul_zero]
 have cw:0≤wScale L c:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg pos.le lp.le) ((div_le_iff₀ lp).2 (eq.mp jn)))
 rw[pole,abs_zero,zero_add,abs_of_nonneg cw,abs_of_nonpos (sub_nonpos.mpr (eq.mp jn))] at B
 rw[show wScale L 0=0 by simp[wScale],abs_zero,zero_add,sub_zero,abs_of_pos pos,abs_of_nonneg cw] at A
 have d:((n-1-j:ℕ):ℝ)=(n:ℝ)-1-j:=by rw[Nat.cast_sub (by omega),Nat.cast_sub (by omega:1≤n),Nat.cast_one]
 change wScale L c≤((levelN n j:ℝ)+3/4)*h
 by_cases near:j≤n-1-j
 · simp only[levelN,min_eq_left near];rw[ce] at A ⊢;exact A
 · simp only[levelN,min_eq_right (le_of_not_ge near),d]
   have W:π*L-c=((n:ℝ)-1-j+3/4)*h:=by rw[←mid,ce];ring
   linarith only[B,W]
lemma retained_level {r L n:ℕ}(lp:0<(L:ℝ))(high:310≤r+2)(hu:mesh L (2*n+1)≤6){j:ℕ}(hj:j∈kept r L (2*n+1)):
 j<n ∧ 45≤levelN n j:=by
 obtain ⟨jm,cv⟩:=mem_filter.mp hj
 have m:(310:ℝ)≤(r:ℝ)+2:=by exact_mod_cast high
 have wpos:0<wScale L (centerAt L (2*n+1) j):=lt_of_lt_of_le (by positivity) cv
 obtain ⟨_,e,b⟩:=physical_centers lp j (mem_range.mp jm)
 have jj:=e.mp wpos
 refine ⟨jj,?_⟩;by_contra! less
 have dl:(levelN n j:ℝ)≤44:=by exact_mod_cast (by omega:levelN n j≤44)
 have l:=b jj
 have u:=mul_le_mul_of_nonneg_left hu (show 0≤(levelN n j:ℝ)+3/4 by positivity)
 change ((r:ℝ)+2)/(144/125)≤_ at cv
 linarith only[l,u,dl,m,cv]
#print axioms retained_level
end
end SphericalDesigns.Mask.Tail
