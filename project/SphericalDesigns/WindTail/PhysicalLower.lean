import SphericalDesigns.WindTail.ScalarDensity
import SphericalDesigns.WindTail.OmittedTerms
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Sample Coefficients SphericalDesigns.Polar SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1500000
theorem four_cont {r k L:ℕ}(top:r+2+k<L)(high:310≤r+2)(w:Fin (k+1)→ℂ):
 Continuous (physicalFour (r+2) L (nativePsi (r+2) k L w)):=by
 have cfun (j d:Bool):Continuous (originalCG j d (r+2) L (nativePsi (r+2) k L w)):=by
   obtain ⟨A,ha⟩:=signed_native_repr top (by omega:151<r+2) j w
   have e:(originalCG j d (r+2) L (nativePsi (r+2) k L w))=Gsignal A (valRadius j) d:=by
     funext y;simpa only[Nat.cast_add,Nat.cast_ofNat] using (G_matches j d w A ha y).symm
   rw[e];unfold Gsignal Wind.modeFun Xchar;fun_prop
 exact ((((cfun false false).norm.pow 2).add ((cfun true false).norm.pow 2)).add
   ((cfun false true).norm.pow 2)).add ((cfun true true).norm.pow 2)
theorem positive_ordinate {m k L:ℕ}(hi:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){y:ℝ}
 (wp:0<wScale L y)(cut:xScale (m+1) L y≤116/100):
 let M:ℝ:=m+1;let x:=xScale M L y;let F:=modePoint (m:=m) L (y/L) w
 94/100*wScale L y*F≤physicalFour M L (nativePsi (m+1) k L w) y+extra x*(wScale L y*F):=by
 let M:ℝ:=m+1;let x:=xScale M L y
 have mh:310≤M:=by dsimp[M];exact_mod_cast hi
 have mp:0<M:=by linarith
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have xp:0≤x:=div_nonneg mp.le wp.le
 have j:=equation_ten (nativeV (m:=m) L (y/L) w) (nativeH (m:=m) L (y/L) w) x (cos (y/L)) M xp cut (abs_cos_le_one _) mh
 have ep:=filtered_as_physical lp.ne' mp wp.ne' (physical_jet (m:=m) (L:=L) w y)
 rw[physical_east] at ep
 change physicalFour M L (nativePsi (m+1) k L w) y/|wScale L y|=filteredEnergy M (cos (y/L)) x _ _ at ep
 unfold filteredEnergy at ep
 rw[abs_of_nonneg xp,abs_of_pos wp] at ep
 rw[norm_mode,←ep] at j
 dsimp only
 have c:=mul_le_mul_of_nonneg_left j wp.le
 rw[mul_add,mul_div_cancel₀ _ wp.ne'] at c
 linarith only[c]
#print axioms positive_ordinate
end
end SphericalDesigns.Mask.Tail
