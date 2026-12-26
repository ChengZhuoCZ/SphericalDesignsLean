import SphericalDesigns.WindTail.OriginalIntegral
namespace SphericalDesigns.Mask.Tail
open Real Set MeasureTheory Finset Sample Coefficients SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1700000
/-- Sum the *two* filtered-channel sampling inequalities on the physical
shifted grid; the exact pole-normalized signal is used even at a node-pole collision. -/
theorem full_physical_grid {r k L M:ℕ}[NeZero M](top:r+2+k<L)(hi:310≤r+2)(lm:L<M)
 (al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)(w:Fin (k+1)→ℂ)
 (z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S)(c:ℝ):
 let f:=nativePsi (r+2) k L w;let H:=physicalFour (r+2) L f
 (21/10000:ℝ)*(∫y in (0:ℝ)..π*L,H y) ≤
 mesh L M*∑j:ZMod M,pairSigned (r+2) L f (site L z s false j+c) (site L z s true j+c):=by
 let m:ℝ:=r+2;let f:=nativePsi (r+2) k L w
 let U:=fun a b=>originalCG a b m L f
 let F:=fun a y=>‖U a false y‖^2+‖U a true y‖^2
 let G:=physicalFour m L f
 let costs:=fun a (p:Bool×Bool×ZMod M)=>wSigned p.1 p.2.1*
   ‖mix p.2.1 (U a p.1 (site L z s false p.2.2+c)) (U a p.1 (site L z s true p.2.2+c))‖^2
 have src (a:Bool):21/10000*(∫y in (0:ℝ)..Tperiod L,F a y)≤mesh L M*∑p,costs a p:=by
  simpa only[Nat.cast_add,Nat.cast_ofNat] using native_translated top (by omega) lm al ah a w z s hz hs c
 have uc (a b:Bool):Continuous (U a b):=by
  obtain ⟨A,ha⟩:=signed_native_repr top (by omega:151<r+2) a w
  have E:U a b=Gsignal A (valRadius a) b:=by
    funext y;simpa only[Nat.cast_add,Nat.cast_ofNat] using (G_matches a b w A ha y).symm
  rw[E];unfold Gsignal modeFun Xchar;fun_prop
 have Fc (a:Bool):Continuous (F a):=((uc a false).norm.pow 2).add ((uc a true).norm.pow 2)
 have E:G=fun y=>F false y+F true y:=by funext y;dsimp[G,F,U,physicalFour];ring
 have sumE:(∫y in (0:ℝ)..Tperiod L,G y)=
  (∫y in (0:ℝ)..Tperiod L,F false y)+(∫y in (0:ℝ)..Tperiod L,F true y):=by
   rw[E,intervalIntegral.integral_add ((Fc false).intervalIntegrable ..) ((Fc true).intervalIntegrable ..)]
 have P: 0≤(L:ℝ):=Nat.cast_nonneg _
 have mid:(∫y in (0:ℝ)..π*L,G y)≤∫y in (0:ℝ)..Tperiod L,G y:=by
  apply intervalIntegral.integral_mono_interval (le_refl _) (mul_nonneg pi_pos.le P) (by unfold Tperiod;nlinarith only[mul_nonneg pi_pos.le P])
    (Filter.Eventually.of_forall (fun x=>by dsimp[G,physicalFour];positivity)) ((four_cont top hi w).intervalIntegrable ..)
 have costsE:(∑j:ZMod M,pairSigned m L f (site L z s false j+c) (site L z s true j+c))=
    (∑p,costs false p)+(∑p,costs true p):=by
   simp only[costs,Fintype.sum_prod_type,Fintype.sum_bool]
   simp only[pairSigned,fourReal,sum_add_distrib,U];ring
 dsimp only;change (21/10000:ℝ)*(∫y in (0:ℝ)..π*L,G y) ≤ mesh L M*_
 rw[costsE,mul_add]
 linarith only[src false,src true,mid,sumE]
#print axioms full_physical_grid
end
end SphericalDesigns.Mask.Tail
