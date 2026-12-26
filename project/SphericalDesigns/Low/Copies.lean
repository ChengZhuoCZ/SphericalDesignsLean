import SphericalDesigns.Low.Regions

/-! Bounding the omitted translates for each physical residue, then
summing the perturbed lattice and returning to the finite grid. -/
namespace SphericalDesigns.Construction.Low
open Real Set Finset MeasureTheory SphericalDesigns.Wind Window MeridianFourier Sampling Transition SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1000000

def localSite (a₀:Fin 4) {n:ℕ}(L:ℕ)(d:Bool×Fin (2*n+1)→ℝ)(i:Copies (2*n+1)):ℝ:=copySite L (2*n+1) i+
 if i.2=0 ∧ keptAt a₀ n i.1.2 then d i.1 else 0
theorem sum_one_residue {a₀:Fin 4} {L n j:ℕ}(ll:950≤(L:ℝ))(jm:j<2*n+1)(hl:2≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤5941/1000) (wide:border a₀≤π*L-border a₀)
 (b s:Bool)(p:ℕ)(A:ℕ→ℝ)(d:Bool×Fin (2*n+1)→ℝ):
 let i:Bool×Fin (2*n+1):=(s,⟨j,jm⟩);let V:=fun y=>(profile b L p A y)^2
 let c:=centerAt L (2*n+1) j+sideOffset s
 let W:=fun k:ℤ=>V (localSite a₀ L d (i,k))*weightedWindow L (border a₀) (localSite a₀ L d (i,k))
 Summable W ∧ (∑'k,W k)≤(if keptAt a₀ n j then V (c+d i)*weightedWindow L (border a₀) (c+d i) else 0)+((loss a₀:ℝ))*V c:=by
 classical
 intro i V c W
 let J:=skip a₀ n j
 let F:=fun k:ℤ=>weightedWindow L (border a₀) (c+Tperiod L*k)
 let H:=if keptAt a₀ n j then V (c+d i)*weightedWindow L (border a₀) (c+d i) else 0
 let q:=fun k:ℤ=>if k=0 then H else 0
 have off:|sideOffset s|≤1/2:=by cases s <;>norm_num[sideOffset]
 have cost:=omitted_cost ll jm hl hu wide off
 change Summable (fun k:J=>F k) ∧ (∑'k:J,F k)<(loss a₀:ℝ) at cost
 have tailS:Summable (J.indicator F):=summable_subtype_iff_indicator.mp cost.1
 have tailQ:=tailS.mul_left (V c)
 have single:HasSum q H:=by simpa only[q] using (hasSum_ite_eq (0:ℤ) H)
 have lp:0<L:=by exact_mod_cast (show 0<(L:ℝ) by linarith only[ll])
 have split(k:ℤ):W k=q k+V c*J.indicator F k:=by
  by_cases k0:k=0
  · subst k
    by_cases keep:keptAt a₀ n j
    · have nj : (0:ℤ)∉J:=by dsimp[J,skip];change ¬(_∨_∨_);rcases keep with ⟨a,b⟩;omega
      simp only[W,localSite,copySite,i,Int.cast_zero,mul_zero,add_zero,zero_add,q,if_true,H,keep,true_and,if_pos,Set.indicator_of_notMem nj,mul_zero,c]
    · have yj:(0:ℤ)∈J:=by change _∨_∨_;unfold keptAt at keep;omega
      simp only[W,localSite,copySite,i,Int.cast_zero,mul_zero,add_zero,zero_add,q,if_true,H,keep,true_and,if_false,Set.indicator_of_mem yj,F,c]
  · have mem:k∈J:=Or.inl k0
    have eq:localSite a₀ L d (i,k)=c+Tperiod L*k:=by simp[localSite,copySite,i,c,k0]
    rw[show W k=V (localSite a₀ L d (i,k))*weightedWindow L (border a₀) (localSite a₀ L d (i,k)) by rfl,eq,Set.indicator_of_mem mem]
    simp only[q,if_neg k0,zero_add,V,F,copy_profile b lp]
 have hS:Summable W:=(single.summable.add tailQ).congr (fun k=>(split k).symm)
 refine ⟨hS,?_⟩
 rw[tsum_congr split,single.summable.tsum_add tailQ,single.tsum_eq,tsum_mul_left,←tsum_subtype J F]
 change H+V c*(∑'k:J,F k)≤H+(loss a₀:ℝ)*V c
 have Hc:=mul_le_mul_of_nonneg_left cost.2.le (sq_nonneg (profile b L p A c));linarith only[Hc]

theorem center_rings {a₀:Fin 4} {u₀:ℝ} (cu:border a₀+130≤u₀) {L n p:ℕ}(ll:950≤(L:ℝ))(lm:L<2*n+1)(pL:p≤L)
 (al:661/1250≤((2*n+1:ℕ):ℝ)/L/2)(ah:((2*n+1:ℕ):ℝ)/L/2≤π/2)
 (hl:2≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤5941/1000) (core:u₀≤π*L-u₀)(b:Bool)(A:ℕ→ℝ)
 (d:Bool×Fin (2*n+1)→ℝ)(hd:∀i,keptAt a₀ n i.2→|d i|≤26/1000):
 let M:=2*n+1;let V:=fun y=>(profile b L p A y)^2
 let c:=fun i:Bool×Fin M=>centerAt L M i.2+sideOffset i.1
 106/1000*(98/100)*(∫y in (u₀:ℝ)..π*L-u₀,SphericalDesigns.Construction.PolarSampling.weight L y*V y)≤
 mesh L M/2*(∑i:Bool×Fin M,if keptAt a₀ n i.2 then V (c i+d i)*weightedWindow L (border a₀) (c i+d i) else 0)+
 4*((loss a₀:ℝ))*(∫y in (0:ℝ)..π*L,V y):=by
 classical
 intro M V c
 let a:ℝ:=(M:ℝ)/L;let τ:=3/4*mesh L M;let e:=copiesEquiv M
 let x:=localSite a₀ L d
 let dd:=fun i:Grid=>if (e i).2=0 ∧ keptAt a₀ n (e i).1.2 then d (e i).1 else 0
 let F:=fun i:Copies M=>V (x i)*weightedWindow L (border a₀) (x i)
 let H:=fun i:Bool×Fin M=>if keptAt a₀ n i.2 then V (c i+d i)*weightedWindow L (border a₀) (c i+d i) else 0
 have lp:0<L:=by exact_mod_cast (show 0<(L:ℝ) by linarith only[ll])
 have step(i:Grid):|dd i|≤26/1000:=by dsimp[dd];split <;>rename_i h;exact hd _ h.2;norm_num
 have sites(i:Grid):idealSite a τ i+dd i=x (e i):=by
  have h:=copy_at (M:=M) lp (e i)
  rw[Equiv.symm_apply_apply] at h
  change idealSite a τ i+dd i=copySite L M (e i)+dd i
  rw[show idealSite a τ i=copySite L M (e i) from h]
 have wide : border a₀≤π*L-border a₀:=by linarith only[cu,core]
 have cb:=border_nonneg a₀
 have per(i:Bool×Fin M):Summable (fun k:ℤ=>F (i,k)) ∧ (∑' k:ℤ,F (i,k))≤H i+(loss a₀:ℝ)*V (c i):=
  sum_one_residue ll i.2.isLt hl hu wide b i.1 p A d
 have z0(z:ℝ):0≤weightedWindow L (border a₀) z:=by
   have lpos:0<(L:ℝ):=by exact_mod_cast lp
   have big:(border a₀)≤π*L-(border a₀):=wide
   apply intervalIntegral.integral_nonneg big
   intro y hy;apply mul_nonneg _ (sq_nonneg _)
   exact mul_nonneg lpos.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg (by linarith only[hy.1,cb]) lpos.le) ((div_le_iff₀ lpos).mpr (by linarith only[hy.2,cb])))
 have sf:Summable F:=(summable_prod_of_nonneg (fun i=>mul_nonneg (sq_nonneg _) (z0 (x i)))).mpr ⟨fun i=>(per i).1,(hasSum_fintype _).summable⟩
 have hr:=e.summable_iff.mpr sf
 have hx:Summable (fun i=>(profile b L p A (idealSite a τ i+dd i))^2*weightedWindow L (border a₀) (idealSite a τ i+dd i)):=by simpa only[sites] using hr
 have P:=integrated_center al ah τ dd step b ll pL A cb cu core hx
 change _≤π/a*(∑' i:Grid,V (idealSite a τ i+dd i)*weightedWindow L (border a₀) (idealSite a τ i+dd i)) at P
 simp_rw[sites] at P
 change _≤π/a*(∑'i:Grid,F (e i)) at P
 rw[e.tsum_eq F,sf.tsum_prod,tsum_fintype] at P
 have A1:=sum_le_sum (s:=univ) (fun i _=>(per i).2)
 rw[sum_add_distrib,←mul_sum] at A1
 have mh:π/a=mesh L M/2:=by dsimp[a,mesh,Tperiod];field_simp <;>ring
 rw[mh] at P
 have Z:=mul_le_mul_of_nonneg_left A1 (show 0≤mesh L M/2 by linarith only[hl])
 have I:=finite_ideal_both lp lm pL b A
 change _≤mesh L M/2*(∑i,H i)+4*((loss a₀:ℝ))*(∫y in (0:ℝ)..π*L,V y)
 dsimp only[V,c,H] at Z I ⊢
 linarith only[P,Z,mul_le_mul_of_nonneg_left I (loss_pos a₀)]

end
end SphericalDesigns.Construction.Low
