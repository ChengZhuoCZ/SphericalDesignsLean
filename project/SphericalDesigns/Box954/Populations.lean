import SphericalDesigns.Mass954.ActualRows
import SphericalDesigns.Box954.TrueHigher
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real
noncomputable section
set_option maxHeartbeats 900000
def firstSize (j:Fin 504):ℕ:=if (distIx j).val=0 then mass j.val else mass j.val/2
def secondSize (j:Fin 504):ℕ:=mass j.val-firstSize j
theorem actual_split(j:Fin 504):
 firstSize j+secondSize j=mass j.val ∧
 (if (distIx j).val=0 then firstSize j=13 ∧ secondSize j=0 else firstSize j=secondSize j):=by
 have h: (if (distIx j).val=0 then mass j.val=13 else 2∣mass j.val):=(Fast.okPopAll j).2.2.1
 by_cases p:(distIx j).val=0
 · simp[p] at h;simp[firstSize,secondSize,p,h]
 · rw[if_neg p] at h;obtain ⟨u,eu⟩:=h;simp only[firstSize,secondSize,if_neg p,eu];omega
theorem equal_or_collapsed(j:Fin 504){X Y s:ℝ}
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2):
 firstSize j=secondSize j ∨ s=0:=by
 by_cases h:(distIx j).val=0
 · right;rw[if_pos h] at shape;nlinarith only[shape]
 · left;simpa only[if_neg h] using (actual_split j).2
/-- For the actual unequal central pair and the single-ring poles the exact
physical moment is the analytic source; the 13 point cap is never silently
split as two half-integer polygons. -/
theorem actual_moved_power (j:Fin 504)(b:ℕ){X Y s:ℝ}
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2)
 (f:Fin (firstSize j)→ℝ)(g:Fin (secondSize j)→ℝ):
 let z:=X/(mass j.val:ℝ)
 let v:=if (distIx j).val=0 then (z^2-1/4)/2 else Y/(mass j.val:ℝ)
 ((∑i,(z+s+f i)^b)+(∑i,(z-s+g i)^b))/(b.factorial:ℝ)-
 (mass j.val:ℝ)*originLinear b z v=signedRemainder b z v s (mass j.val) f g:=by
 dsimp only
 have h:((firstSize j:ℕ):ℝ)+(secondSize j:ℝ)=(mass j.val:ℝ):=by exact_mod_cast (actual_split j).1
 simpa only[h] using moved_sum_eq b (equal_or_collapsed j shape) (z:=X/(mass j.val:ℝ))
   (v:=if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ)) f g
theorem offsets_in_band (j:Fin 504){X Y s:ℝ}
 (inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2):
 |X/mass j.val|+|s| < (Transition.Geom.Raw.threshold (distIx j).val:ℝ):=by
 let R:=Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)
 have cert:=Transition.Geom.Tables.all_grid sourceIndex (distIx j)
 by_cases e:(distIx j).val=0
 · rw[if_pos e] at shape
   have zs:s=0:=by nlinarith only[shape]
   have H:=(Transition.Geom.Raw.normalize R cert inside (original_lower j) (original_top j)).1
   rw[zs,abs_zero,add_zero]
   exact H.trans_lt ((Rat.cast_lt (K:=ℝ)).2 cert.2.2.2.2.1)
 · rw[if_neg e] at shape
   have H:=(Transition.Geom.Raw.physical R cert (Nat.pos_of_ne_zero e) inside (original_lower j) (original_top j)).2.2
   rw[←shape,Real.sqrt_sq_eq_abs] at H;exact H
theorem actual_movement_bounds (j:Fin 504){X Y s:ℝ}
 (inside:(Transition.Geom.atRing (Transition.Geom.Tables.grid sourceIndex) (distIx j)).represented X Y)
 (shape:s^2=1/4+2*(if (distIx j).val=0 then ((X/(mass j.val:ℝ))^2-1/4)/2 else Y/(mass j.val:ℝ))-(X/(mass j.val:ℝ))^2)
 {v:ℝ}(mv:|v|≤85/1000):
 |X/mass j.val+s+v|<1 ∧ |X/mass j.val-s+v|<1:=by
 have hi:=offsets_in_band j inside shape
 have cap:(Transition.Geom.Raw.threshold (distIx j).val:ℝ)≤9/10:=by
   unfold Transition.Geom.Raw.threshold;split_ifs <;>norm_num
 have xp:=(abs_add_le (X/(mass j.val:ℝ)) s).trans_lt (hi.trans_le cap)
 have xm:=(abs_sub (X/(mass j.val:ℝ)) s).trans_lt (hi.trans_le cap)
 have u:=abs_add_le (X/(mass j.val:ℝ)+s) v
 have d:=abs_add_le (X/(mass j.val:ℝ)-s) v
 constructor <;>linarith only[xp,xm,mv,u,d]
#print axioms offsets_in_band
#print axioms actual_moved_power
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
