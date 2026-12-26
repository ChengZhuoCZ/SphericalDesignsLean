import SphericalDesigns.WindTail.NegativeGrid
import SphericalDesigns.WindTail.NegativeTrace
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients
noncomputable section
set_option maxHeartbeats 1150000
theorem negative_grid_cost {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(w:Fin (k+1)→ℂ)
 {c h:ℝ}(hl:592/100≤h)(hu:h≤6)(s:Finset ℕ)(y:ℕ→ℝ)
 (neg:∀j∈s,π*L≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L)
 (away:∀j∈s,wScale L ((j:ℝ)*h+c)≤-((r:ℝ)+2)/(144/125))
 (disp:∀j∈s,|y j-((j:ℝ)*h+c)|≤9/10):
 h*∑j∈s,physicalFour (r+2) L (nativePsi (r+2) k L w) (y j)≤
 (3/10^7)*nativeEnergy (r+1) k w:=by
 have mp:310≤((r:ℝ)+2):=by exact_mod_cast mass
 have mag j (hj:j∈s):((r:ℝ)+2)/(144/125)≤|wScale L ((j:ℝ)*h+c)|:=by
   rw[abs_of_nonpos (show wScale L _≤0 by linarith only[away j hj,mp])]
   linarith only[away j hj]
 have A:=negative_grid30 top mass w hl hu s y neg mag disp
 have piece j (hj:j∈s):physicalFour (r+2) L (nativePsi (r+2) k L w) (y j)≤
 (1/10^8:ℝ)*(|wScale L (y j)| *modePoint (m:=r+1) L (y j/L) w):=by
   have I:=negative_ordinates (m:=r+1) mass top w (y:=y j) (c:=(j:ℝ)*h+c)
   push_cast at I
   have M:(r:ℝ)+1+1=r+2:=by ring
   rw[M] at I
   have J:=I (away j hj) (disp j hj)
   convert J using 1 <;>norm_num <;>ring
 have B:=sum_le_sum piece
 rw[←mul_sum] at B
 have C:=mul_le_mul_of_nonneg_left B (by linarith only[hl]:0≤h)
 have U:=mul_le_mul_of_nonneg_left A (by positivity:0≤(1/10^8:ℝ))
 linarith only[C,U]
#print axioms negative_grid_cost
end
end SphericalDesigns.Mask.Tail
