import SphericalDesigns.WindTail.RingWindowWeight
import SphericalDesigns.WindTail.FiniteWindowLower
namespace SphericalDesigns.Mask.Tail
open Real Finset SphericalDesigns.Wind SphericalDesigns.Construction.MeridianFourier Sample Coefficients
noncomputable section
set_option maxHeartbeats 800000
def activeRings(n:ℕ):Finset ℕ:=(range (2*n+1)).filter (actualRing n)
def ringScalar (L n:ℕ)(z s:Shift (2*n+1))(F:ℝ→ℝ):ℝ:=
 ∑j∈activeRings n,wScale L (centerAt L (2*n+1) j)*(F (actualSite L z s false j)+F (actualSite L z s true j))
lemma actual_wing {L M:ℕ}[NeZero M](z s:Shift M)(b:Bool)(j:Fin M):
 centerAt L M j+sideOffset b+displ z s (!b) (j.val:ZMod M)=actualSite L z s (!b) j:=by
 dsimp only[actualSite,site];rw[ZMod.val_natCast,Nat.mod_eq_of_lt j.isLt];cases b <;>dsimp[centerAt,sideOffset] <;>ring
theorem weighted_pairs {L n p:ℕ}(ll:950≤(L:ℝ))(lm:L<2*n+1)(pL:p≤L)
 (al:661/1250≤((2*n+1:ℕ):ℝ)/L/2)(ah:((2*n+1:ℕ):ℝ)/L≤1060/1000)(b:Bool)(A:ℕ→ℝ)
 (z s:Shift (2*n+1))(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 let M:=2*n+1;let V:=fun y=>(profile b L p A y)^2
 70/1000*(98/100)^2*(∫y in (0:ℝ)..π*L,ramp (π*L) y*wScale L y*V y)≤
 mesh L M/2*ringScalar L n z s V+4*(15/100000)*(∫y in (0:ℝ)..π*L,V y):=by
 classical
 intro M V
 let h:=mesh L M;let c:=centerAt L M;let d:=fun i:Bool×Fin M=>displ z s (!i.1) (i.2.val:ZMod M)
 let Y:=fun i:Bool×Fin M=>c i.2+sideOffset i.1+d i
 let W:=fun i:Bool×Fin M=>if actualRing n i.2 then V (Y i)*Construction.Window.weightedWindow L 550 (Y i) else 0
 let B:=fun i:Bool×Fin M=>if actualRing n i.2 then wScale L (c i.2)*V (actualSite L z s (!i.1) i.2) else 0
 have lp:0<L:=by exact_mod_cast (show 0<(L:ℝ) by linarith only[ll])
 have bounds:=real_mesh lp lm (by linarith only[al]) ah
 have hp:0≤h:=by linarith only[bounds.1]
 have A0:((M:ℝ)/L)/2≤π/2:=by linarith only[ah,pi_gt_three]
 have disp(i):|d i|≤652/10000:=by convert shift_bound z s hz hs (!i.1) (i.2.val:ZMod M) using 1;norm_num[δ,Z,S]
 have H:=finite_rings_window_lower ll lm pL al A0 (by linarith only[bounds.1]) bounds.2 b A d (fun i _=>disp i)
 let I:=∫y in (0:ℝ)..π*L,V y
 let R:=∫y in (0:ℝ)..π*L,ramp (π*L) y*wScale L y*V y
 change 70/1000*(98/100)*R≤h/2*(∑i,W i)+4*(15/100000)*I at H
 have op(i:Bool×Fin M):98/100*W i≤B i:=by
  dsimp only[W,B];by_cases k:actualRing n i.2
  · rw[if_pos k,if_pos k,show Y i=actualSite L z s (!i.1) i.2 from actual_wing z s i.1 i.2]
    have wr:=kept_window_weight ll k bounds.1 (site_gap L z s hz hs (!i.1) i.2 i.2.isLt)
    have J:=mul_le_mul_of_nonneg_right wr (sq_nonneg (profile b L p A (actualSite L z s (!i.1) i.2)))
    dsimp only[V,c];linarith only[J]
  · simp only[if_neg k,mul_zero,le_refl]
 have ops:=sum_le_sum (s:=univ) (fun i _=>op i)
 rw[←mul_sum] at ops
 have normB:(∑i,B i)=ringScalar L n z s V:=by
  dsimp[B,ringScalar,activeRings,c]
  rw[Fintype.sum_prod_type,Fintype.sum_bool]
  simp only[Bool.not_true,Bool.not_false]
  rw[←sum_add_distrib,sum_filter,←Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl;intro j hj;by_cases a:actualRing n j <;>simp [a,mul_add,M]
 have NN:0≤I:=intervalIntegral.integral_nonneg (mul_nonneg pi_pos.le (Nat.cast_nonneg L)) (fun y _=>sq_nonneg _)
 rw[normB] at ops
 have P:=mul_le_mul_of_nonneg_left ops (show 0≤h/2 by linarith only[hp])
 change 70/1000*(98/100)^2*R≤h/2*ringScalar L n z s V+4*(15/100000)*I
 linarith only[H,P,NN]
#print axioms weighted_pairs
end
end SphericalDesigns.Mask.Tail
