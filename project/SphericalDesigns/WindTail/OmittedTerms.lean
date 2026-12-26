import SphericalDesigns.WindTail.CapCost
import SphericalDesigns.WindTail.TranslatedGrid
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1400000
def pairSigned (m L:ℝ)(f:ℝ→ℂ)(a b:ℝ):ℝ:=
 fourReal fun j d=>wSigned d false*‖Wind.mix false (originalCG j d m L f a) (originalCG j d m L f b)‖^2+
                   wSigned d true*‖Wind.mix true (originalCG j d m L f a) (originalCG j d m L f b)‖^2
lemma avg_ineq (x y:ℂ):‖Wind.mix false x y‖^2≤(‖x‖^2+‖y‖^2)/2:=by
 have h:=norm_add_le x y
 have b:=sq_le_sq' (by linarith only[norm_nonneg x,norm_nonneg y,norm_nonneg (x+y)]:-(‖x‖+‖y‖)≤‖x+y‖) h
 simp only[Wind.mix,Bool.false_eq_true,ite_false,norm_div,norm_ofNat]
 rw[show ‖(2:ℂ)‖=(2:ℝ) by exact Complex.norm_of_nonneg (by norm_num : (0:ℝ)≤2)]
 nlinarith only[b,sq_nonneg (‖x‖-‖y‖)]
theorem pair_upper(m L:ℝ)(f:ℝ→ℂ)(a b:ℝ):pairSigned m L f a b≤
 154/1000*((physicalFour m L f a+physicalFour m L f b)/2):=by
 have each(j d:Bool):wSigned d false*‖Wind.mix false (originalCG j d m L f a) (originalCG j d m L f b)‖^2+
  wSigned d true*‖Wind.mix true (originalCG j d m L f a) (originalCG j d m L f b)‖^2 ≤
  154/1000*((‖originalCG j d m L f a‖^2+‖originalCG j d m L f b‖^2)/2):=by
   let x:=originalCG j d m L f a;let y:=originalCG j d m L f b
   have p:wSigned d false≤154/1000:=by cases d <;>norm_num[wSigned,γ]
   have n:wSigned d true≤0:=by cases d <;>norm_num[wSigned,η]
   have A:=mul_le_mul_of_nonneg_right p (sq_nonneg ‖Wind.mix false x y‖)
   have B:=mul_nonpos_of_nonpos_of_nonneg n (sq_nonneg ‖Wind.mix true x y‖)
   dsimp only[x,y] at A B
   linarith only[A,B,avg_ineq x y]
 dsimp only[pairSigned,fourReal,physicalFour]
 linarith only[each true false,each false true,each true true,each false false]
lemma pair_total_bound (m L h:ℝ)(hp:0≤h)(f:ℝ→ℂ)(a b:ℕ→ℝ)(s:Finset ℕ)(bound:ℝ)
 (A:h*∑j∈s,physicalFour m L f (a j)≤bound)(B:h*∑j∈s,physicalFour m L f (b j)≤bound):
 h*∑j∈s,pairSigned m L f (a j) (b j)≤154/1000*bound:=by
 have P:=sum_le_sum (s:=s) (fun j _=>pair_upper m L f (a j) (b j))
 simp_rw[div_eq_mul_inv,←mul_assoc] at P
 rw[←sum_mul,←mul_sum,sum_add_distrib] at P
 have C:=mul_le_mul_of_nonneg_left P hp
 linarith only[A,B,C]
/-- Section 37: the genuine full omitted signed grid mass, with both
physical window polynomials differentiated and without excluding poles. -/
theorem true_omitted_cost {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(w:Fin (k+1)→ℂ)
 {c h:ℝ}(hl:592/100≤h)(hu:h≤6)(cap neg:Finset ℕ)(a b:ℕ→ℝ)
 (ci:∀j∈cap,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L)
 (cs:∀j∈cap,|wScale L ((j:ℝ)*h+c)|≤((r:ℝ)+2)/(144/125))
 (ni:∀j∈neg,π*L≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L)
 (ns:∀j∈neg,wScale L ((j:ℝ)*h+c)≤-((r:ℝ)+2)/(144/125))
 (d:∀j,j∈cap ∨ j∈neg→|a j-((j:ℝ)*h+c)|≤9/10 ∧ |b j-((j:ℝ)*h+c)|≤9/10):
 let cost:=fun j=>pairSigned (r+2) L (nativePsi (r+2) k L w) (a j) (b j)
 h*(∑j∈cap,cost j)+h*(∑j∈neg,cost j)≤5/10^5*nativeEnergy (r+1) k w:=by
 have eq:((r+1:ℕ):ℝ)+1=(r:ℝ)+2:=by push_cast;ring
 have CP:=polar_grid_cost (m:=r+1) mass top w hl hu cap ci (by intro j hj;rw[eq];exact cs j hj)
 have ca:=CP a (fun j hj=>(d j (.inl hj)).1);have cb:=CP b (fun j hj=>(d j (.inl hj)).2)
 rw[eq] at ca cb
 have NG:=negative_grid_cost (c:=c) top mass w hl hu neg
 have na:=NG a ni ns (fun j hj=>(d j (.inr hj)).1);have nb:=NG b ni ns (fun j hj=>(d j (.inr hj)).2)
 have h0:0≤h:=by linarith only[hl]
 have C:=pair_total_bound _ _ h h0 _ a b cap _ ca cb
 have N:=pair_total_bound _ _ h h0 _ a b neg _ na nb
 dsimp only
 linarith only[C,N,enPos (r+1) k w]
#print axioms true_omitted_cost
end
end SphericalDesigns.Mask.Tail
