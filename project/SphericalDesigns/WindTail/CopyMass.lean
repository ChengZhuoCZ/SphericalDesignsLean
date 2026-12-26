import SphericalDesigns.WindTail.CopyEnumeration
import SphericalDesigns.WindTail.IntegratedSampling
import SphericalDesigns.WindTail.FiniteSampling
namespace SphericalDesigns.Mask.Tail
open Real Set Finset MeasureTheory SphericalDesigns.Wind SphericalDesigns.Construction.Window SphericalDesigns.Construction.MeridianFourier
noncomputable section
set_option maxHeartbeats 800000
def actualRing (n j:ℕ):Prop:=j<n ∧ 45≤levelN n j
instance(n j):Decidable (actualRing n j):=inferInstanceAs (Decidable (_∧_))
def trimmedSite {n:ℕ}(L:ℕ)(d:Bool×Fin (2*n+1)→ℝ)(i:Copies (2*n+1)):ℝ:=copySite L (2*n+1) i+
 if i.2=0 ∧ actualRing n i.1.2 then d i.1 else 0
theorem sum_one_residue {L n j:ℕ}(ll:950≤(L:ℝ))(jm:j<2*n+1)(hl:2≤mesh L (2*n+1))(hu:mesh L (2*n+1)≤6)
 (b s:Bool)(p:ℕ)(A:ℕ→ℝ)(d:Bool×Fin (2*n+1)→ℝ):
 let i:Bool×Fin (2*n+1):=(s,⟨j,jm⟩);let V:=fun y=>(profile b L p A y)^2
 let c:=centerAt L (2*n+1) j+sideOffset s
 let W:=fun k:ℤ=>V (trimmedSite L d (i,k))*weightedWindow L 550 (trimmedSite L d (i,k))
 Summable W ∧ (∑'k,W k)≤(if actualRing n j then V (c+d i)*weightedWindow L 550 (c+d i) else 0)+(15/100000)*V c:=by
 classical
 intro i V c W
 let J:=nonphysical n j
 let F:=fun k:ℤ=>weightedWindow L 550 (c+Tperiod L*k)
 let H:=if actualRing n j then V (c+d i)*weightedWindow L 550 (c+d i) else 0
 let q:=fun k:ℤ=>if k=0 then H else 0
 have off:|sideOffset s|≤1/2:=by cases s <;>norm_num[sideOffset]
 have cost:=high_omitted_cost ll jm hl hu off
 change Summable (fun k:J=>F k) ∧ (∑'k:J,F k)<15/100000 at cost
 have tailS:Summable (J.indicator F):=summable_subtype_iff_indicator.mp cost.1
 have tailQ:=tailS.mul_left (V c)
 have single:HasSum q H:=by simpa only[q] using (hasSum_ite_eq (0:ℤ) H)
 have lp:0<L:=by exact_mod_cast (show 0<(L:ℝ) by linarith only[ll])
 have split(k:ℤ):W k=q k+V c*J.indicator F k:=by
  by_cases k0:k=0
  · subst k
    by_cases keep:actualRing n j
    · have nj : (0:ℤ)∉J:=by dsimp[J,nonphysical];change ¬(_∨_∨_);rcases keep with ⟨a,b⟩;omega
      simp only[W,trimmedSite,copySite,i,Int.cast_zero,mul_zero,add_zero,zero_add,q,if_true,H,keep,true_and,if_pos,Set.indicator_of_notMem nj,mul_zero,c]
    · have yj:(0:ℤ)∈J:=by change _∨_∨_;unfold actualRing at keep;omega
      simp only[W,trimmedSite,copySite,i,Int.cast_zero,mul_zero,add_zero,zero_add,q,if_true,H,keep,true_and,if_false,Set.indicator_of_mem yj,F,c]
  · have mem:k∈J:=Or.inl k0
    have eq:trimmedSite L d (i,k)=c+Tperiod L*k:=by simp[trimmedSite,copySite,i,c,k0]
    rw[show W k=V (trimmedSite L d (i,k))*weightedWindow L 550 (trimmedSite L d (i,k)) by rfl,eq,Set.indicator_of_mem mem]
    simp only[q,if_neg k0,zero_add,V,F,copy_profile b lp]
 have hS:Summable W:=(single.summable.add tailQ).congr (fun k=>(split k).symm)
 refine ⟨hS,?_⟩
 rw[tsum_congr split,single.summable.tsum_add tailQ,single.tsum_eq,tsum_mul_left,←tsum_subtype J F]
 change H+V c*(∑'k:J,F k)≤H+15/100000*V c
 have Hc:=mul_le_mul_of_nonneg_left cost.2.le (sq_nonneg (profile b L p A c));linarith only[Hc]
#print axioms sum_one_residue
end
end SphericalDesigns.Mask.Tail
