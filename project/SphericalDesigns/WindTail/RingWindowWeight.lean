import SphericalDesigns.WindTail.CopyMass
namespace SphericalDesigns.Mask.Tail
open Real Set Finset SphericalDesigns.Wind SphericalDesigns.Construction.Window Sample Coefficients
noncomputable section
set_option maxHeartbeats 550000
lemma mid_interior {L n j:ℕ}(keep:actualRing n j)(hl:592/100≤mesh L (2*n+1)):
 let c:=centerAt L (2*n+1) j; 260≤c ∧ c+260≤π*L:=by
 rcases keep with ⟨jn,low⟩
 have J:=le_min_iff.mp low
 have j1:(45:ℝ)≤j:=by exact_mod_cast J.1
 have j2:(j:ℝ)+46≤n:=by exact_mod_cast (by omega:j+46≤n)
 let h:=mesh L (2*n+1)
 have hp:0≤h:=by linarith only[hl]
 have mid:((n:ℝ)+1/2)*h=π*L:=by dsimp[h,mesh,Tperiod];push_cast;field_simp <;>ring
 have expr:centerAt L (2*n+1) j=((j:ℝ)+3/4)*h:=by dsimp[h,centerAt];ring
 rw[expr,←mid]
 change 260≤((j:ℝ)+3/4)*h ∧ ((j:ℝ)+3/4)*h+260≤((n:ℝ)+1/2)*h
 change 592/100≤h at hl
 constructor <;>nlinarith only[mul_le_mul_of_nonneg_right j1 hp,mul_le_mul_of_nonneg_right j2 hp,hl]
theorem kept_window_weight {L n j:ℕ}(ll:950≤(L:ℝ))(keep:actualRing n j)(hl:592/100≤mesh L (2*n+1)){y:ℝ}
 (shift:|y-centerAt L (2*n+1) j|≤3/5):
 98/100*weightedWindow L 550 y≤wScale L (centerAt L (2*n+1) j):=by
 let c:=centerAt L (2*n+1) j
 have lp:0<(L:ℝ):=by linarith only[ll]
 have C:=mid_interior keep hl
 change 260≤c ∧ c+260≤π*L at C
 have sh:=abs_le.mp shift;change -(3/5:ℝ)≤y-c ∧ y-c≤3/5 at sh
 have outer:=integrated_weight_outer (y:=y) (b:=550) lp (by norm_num) (by nlinarith only[ll,mul_le_mul_of_nonneg_right pi_gt_three.le lp.le]) (by linarith only[C.1,sh.1]) (by linarith only[C.2,sh.2])
 have lo:0≤c:=by linarith only[C.1]
 have hi:c≤π*L:=by linarith only[C.2]
 have cw:0≤wScale L c:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg lo lp.le) ((div_le_iff₀ lp).2 hi))
 have mid:100≤wScale L c:=by
  by_contra! small
  have V:=cap_distance (m:=(144/125:ℝ)*100) lp lo hi (by rw[abs_of_nonneg cw];linarith only[small])
  have B:260≤min c (π*L-c):=le_min C.1 (by linarith only[C.2])
  have N:π*((144:ℝ)/125*100)/(2*(144/125))=50*π:=by ring
  rw[N] at V
  have ub:π<4:=Real.pi_lt_four; linarith only[V,B,ub]
 have diff:=true_angle lp y c
 change |wScale L y-wScale L c|≤|y-c| at diff
 change |y-c|≤3/5 at shift
 change weightedWindow L 550 y<wScale L y+1/1000 at outer
 change _≤wScale L c
 linarith only[(le_abs_self (wScale L y-wScale L c)).trans diff,shift,mid,outer]
#print axioms kept_window_weight
end
end SphericalDesigns.Mask.Tail
