import SphericalDesigns.WindTail.CopyMass
namespace SphericalDesigns.Mask.Tail
open Real Set Finset MeasureTheory SphericalDesigns.Wind SphericalDesigns.Construction.Window SphericalDesigns.Construction.MeridianFourier SphericalDesigns.Construction.Sampling
noncomputable section
set_option maxHeartbeats 800000
theorem finite_ideal_both {L M p:ℕ}[NeZero M](lp:0<L)(lm:L<M)(pL:p≤L)(b:Bool)(A:ℕ→ℝ):
 mesh L M/2*(∑i:Bool×Fin M,(profile b L p A (centerAt L M i.2+sideOffset i.1))^2)≤
 4*(∫y in (0:ℝ)..π*L,(profile b L p A y)^2):=by
 let V:=fun y=>(profile b L p A y)^2
 let G:=fun (s:Bool)(r:Fin M)=>V (centerAt L M r+sideOffset s)
 have each(s:Bool):mesh L M*∑r,G s r≤4*(∫y in (0:ℝ)..π*L,V y):=by
  have q:=single_period_bound b lp lm pL A (3/4*mesh L M+sideOffset s)
  rw[univ_range,←Fin.sum_univ_eq_sum_range] at q
  have eq(j:Fin M):((j.val:ZMod M).val:ℝ)*mesh L M+(3/4*mesh L M+sideOffset s)=centerAt L M j+sideOffset s:=by
    rw[ZMod.val_natCast,Nat.mod_eq_of_lt j.isLt];unfold centerAt;ring
  simpa only[eq] using q
 rw[Fintype.sum_prod_type,Fintype.sum_bool]
 linarith only[each true,each false]
theorem finite_rings_window_lower {L n p:ℕ}(ll:950≤(L:ℝ))(lm:L<2*n+1)(pL:p≤L)
 (al:661/1250≤((2*n+1:ℕ):ℝ)/L/2)(ah:((2*n+1:ℕ):ℝ)/L/2≤π/2)
 (hl:2≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤6)(b:Bool)(A:ℕ→ℝ)
 (d:Bool×Fin (2*n+1)→ℝ)(hd:∀i,actualRing n i.2→|d i|≤652/10000):
 let M:=2*n+1;let V:=fun y=>(profile b L p A y)^2
 let c:=fun i:Bool×Fin M=>centerAt L M i.2+sideOffset i.1
 70/1000*(98/100)*(∫y in (0:ℝ)..π*L,ramp (π*L) y*SphericalDesigns.Construction.PolarSampling.weight L y*V y)≤
 mesh L M/2*(∑i:Bool×Fin M,if actualRing n i.2 then V (c i+d i)*weightedWindow L 550 (c i+d i) else 0)+
 4*(15/100000)*(∫y in (0:ℝ)..π*L,V y):=by
 classical
 intro M V c
 let a:ℝ:=(M:ℝ)/L;let τ:=3/4*mesh L M;let e:=copiesEquiv M
 let x:=trimmedSite L d
 let dd:=fun i:Grid=>if (e i).2=0 ∧ actualRing n (e i).1.2 then d (e i).1 else 0
 let F:=fun i:Copies M=>V (x i)*weightedWindow L 550 (x i)
 let H:=fun i:Bool×Fin M=>if actualRing n i.2 then V (c i+d i)*weightedWindow L 550 (c i+d i) else 0
 have lp:0<L:=by exact_mod_cast (show 0<(L:ℝ) by linarith only[ll])
 have step(i:Grid):|dd i|≤652/10000:=by dsimp[dd];split <;>rename_i h;exact hd _ h.2;norm_num
 have sites(i:Grid):idealSite a τ i+dd i=x (e i):=by
  have h:=copy_at (M:=M) lp (e i)
  rw[Equiv.symm_apply_apply] at h
  change idealSite a τ i+dd i=copySite L M (e i)+dd i
  rw[show idealSite a τ i=copySite L M (e i) from h]
 have per(i:Bool×Fin M):Summable (fun k:ℤ=>F (i,k)) ∧ (∑' k:ℤ,F (i,k))≤H i+15/100000*V (c i):=
  sum_one_residue ll i.2.isLt hl hu b i.1 p A d
 have z0(z:ℝ):0≤weightedWindow L 550 z:=by
   have lpos:0<(L:ℝ):=by exact_mod_cast lp
   have big:550≤π*L-550:=by nlinarith only[ll,mul_le_mul_of_nonneg_right pi_gt_three.le lpos.le]
   apply intervalIntegral.integral_nonneg big
   intro y hy;apply mul_nonneg _ (sq_nonneg _)
   exact mul_nonneg lpos.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (by linarith only[hy.1]) lpos.le) ((div_le_iff₀ lpos).mpr (by linarith only[hy.2])))
 have sf:Summable F:=(summable_prod_of_nonneg (fun i=>mul_nonneg (sq_nonneg _) (z0 (x i)))).mpr ⟨fun i=>(per i).1,(hasSum_fintype _).summable⟩
 have hr:=e.summable_iff.mpr sf
 have hx:Summable (fun i=>(profile b L p A (idealSite a τ i+dd i))^2*weightedWindow L 550 (idealSite a τ i+dd i)):=by simpa only[sites] using hr
 have P:=integrated_stable al ah τ dd step b ll pL A hx
 change _≤π/a*(∑' i:Grid,V (idealSite a τ i+dd i)*weightedWindow L 550 (idealSite a τ i+dd i)) at P
 simp_rw[sites] at P
 change _≤π/a*(∑'i:Grid,F (e i)) at P
 rw[e.tsum_eq F,sf.tsum_prod,tsum_fintype] at P
 have A1:=sum_le_sum (s:=univ) (fun i _=>(per i).2)
 rw[sum_add_distrib,←mul_sum] at A1
 have mh:π/a=mesh L M/2:=by dsimp[a,mesh,Tperiod];field_simp <;>ring
 rw[mh] at P
 have Z:=mul_le_mul_of_nonneg_left A1 (show 0≤mesh L M/2 by linarith only[hl])
 have I:=finite_ideal_both lp lm pL b A
 change _≤mesh L M/2*(∑i,H i)+4*(15/100000)*(∫y in (0:ℝ)..π*L,V y)
 dsimp only[V,c,H] at Z I ⊢
 linarith only[P,Z,I]
#print axioms finite_rings_window_lower
end
end SphericalDesigns.Mask.Tail
