import SphericalDesigns.WindTail.PoleZero
import SphericalDesigns.WindTail.NegativeCost
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients
noncomputable section
set_option maxHeartbeats 1250000
lemma half_flip {L:ℝ}(lp:0<L)(x:ℝ):|wScale L (x-π*L)|=|wScale L x|:=by
 simp only[wScale,sub_div,mul_div_cancel_right₀ _ lp.ne',sin_sub_pi,mul_neg,abs_neg]
theorem weight_cap_all {L m c h:ℝ}(lp:0<L)(mass:310≤m)(hl:592/100≤h)(hu:h≤6)
 (s:Finset ℕ)(inside:∀j∈s,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L)
 (cap:∀j∈s,|wScale L ((j:ℝ)*h+c)|≤m/(144/125))(y:ℕ→ℝ)
 (d:∀j∈s,|y j-((j:ℝ)*h+c)|≤9/10):
 h*∑j∈s,|wScale L (y j)| ≤12*m^2:=by
 classical
 let p:=fun j:ℕ=>(j:ℝ)*h+c≤π*L
 let a:=s.filter p
 let b:=s.filter fun j=>¬p j
 have first:=displaced_cap_weight lp mass hl hu a (fun j hj=>⟨(inside j (mem_filter.mp hj).1).1,(mem_filter.mp hj).2⟩)
    (fun j hj=>cap j (mem_filter.mp hj).1) y (fun j hj=>d j (mem_filter.mp hj).1)
 let Y:=fun j=>y j-π*L
 have re(j:ℕ):(j:ℝ)*h+(c-π*L)=(j:ℝ)*h+c-π*L:=by ring
 have second:=displaced_cap_weight (c:=c-π*L) lp mass hl hu b (fun j hj=>by
    have lo:=lt_of_not_ge ((mem_filter.mp hj).2 : ¬(j:ℝ)*h+c≤π*L)
    have hi:=(inside j (mem_filter.mp hj).1).2
    rw[re];constructor <;>linarith only[lo,hi])
    (fun j hj=>by rw[re,half_flip lp];exact cap j (mem_filter.mp hj).1)
    Y (fun j hj=>by dsimp[Y];rw[re,sub_sub_sub_cancel_right];exact d j (mem_filter.mp hj).1)
 simp only[Y,half_flip lp] at second
 have sums:=sum_filter_add_sum_filter_not s p (fun j=>|wScale L (y j)|)
 change _+_= _ at sums
 change h*(∑j∈s.filter p,_)≤_ at first
 change h*(∑j∈s.filter (fun j=>¬p j),_)≤_ at second
 rw[←sums,mul_add];linarith only[first,second]
lemma cap_four_at {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){c y:ℝ}
 (disp:|y-c|≤9/10)(cap:|wScale L c|≤((m:ℝ)+1)/(144/125)):
 ((m:ℝ)+1)^2*physicalFour (m+1) L (nativePsi (m+1) k L w) y ≤
 |wScale L y| *(25/10^6*nativeEnergy m k w):=by
 have mp:310≤(m:ℝ)+1:=by exact_mod_cast high
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 by_cases s:sin (y/L)=0
 · have z:=four_zero high w y s
   push_cast at z;rw[z];simp[wScale,s]
 · have wn:wScale L y≠0:=mul_ne_zero lp.ne' s
   have a:=displaced_near_cap lp mp disp cap
   have cut:287/250≤|xScale (m+1) L y|:=by
    rw[xScale,abs_div,abs_of_pos (by linarith:(0:ℝ)<(m:ℝ)+1)]
    apply (le_div_iff₀ (abs_pos.mpr wn)).mpr
    rw[wScale,abs_mul,abs_of_pos lp];linarith only[a]
   have z:=real_exterior_costs high top w s cut
   have z':= (div_le_iff₀ (abs_pos.mpr wn)).1 z
   exact z'.trans_eq (mul_comm ..)
theorem polar_grid_cost {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ)
 {c h:ℝ}(hl:592/100≤h)(hu:h≤6)(s:Finset ℕ)(inside:∀j∈s,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L)
 (cap:∀j∈s,|wScale L ((j:ℝ)*h+c)|≤((m:ℝ)+1)/(144/125))(y:ℕ→ℝ)
 (d:∀j∈s,|y j-((j:ℝ)*h+c)|≤9/10):
 h*∑j∈s,physicalFour (m+1) L (nativePsi (m+1) k L w) (y j)≤3/10^4*nativeEnergy m k w:=by
 have mp:310≤(m:ℝ)+1:=by exact_mod_cast high
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have v:=weight_cap_all lp mp hl hu s inside cap y d
 have e:=enPos m k w
 have A:=sum_le_sum (fun j hj=>cap_four_at high top w (d j hj) (cap j hj))
 rw[←mul_sum,←sum_mul] at A
 have B:=mul_le_mul_of_nonneg_left A (by linarith only[hl]:0≤h)
 have C:=mul_le_mul_of_nonneg_right v (show 0≤25/10^6*nativeEnergy m k w from mul_nonneg (by norm_num) e)
 apply (le_of_mul_le_mul_left ?_ (sq_pos_of_pos (by linarith:0<(m:ℝ)+1)))
 linarith only[B,C]
#print axioms polar_grid_cost
end
end SphericalDesigns.Mask.Tail
