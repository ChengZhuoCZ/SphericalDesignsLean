import SphericalDesigns.WindTail.PhysicalSkip
import SphericalDesigns.WindTail.PairJets
import Mathlib.Logic.Equiv.Fin.Basic
namespace SphericalDesigns.Mask.Tail
open Real SphericalDesigns.Wind SphericalDesigns.Construction.Sampling SphericalDesigns.Construction.MeridianFourier
noncomputable section
abbrev Copies(M:ℕ):=(Bool × Fin M) × ℤ
def copiesEquiv (M:ℕ)[NeZero M]:Grid≃Copies M where
 toFun i:= ((i.1,((Int.divModEquiv M) (-i.2)).2),((Int.divModEquiv M) (-i.2)).1)
 invFun i:=(i.1.1,-((Int.divModEquiv M).symm (i.2,i.1.2)))
 left_inv:=by
   rintro ⟨b,j⟩;change (b,-((Int.divModEquiv M).symm ((Int.divModEquiv M) (-j))))=(b,j)
   rw[Equiv.symm_apply_apply,neg_neg]
 right_inv:=by
   rintro ⟨⟨b,j⟩,k⟩
   change ((b,(Int.divModEquiv M (-(-((Int.divModEquiv M).symm (k,j))))).2),(Int.divModEquiv M (-(-((Int.divModEquiv M).symm (k,j))))).1)=_
   rw[neg_neg,Equiv.apply_symm_apply]
def sideOffset(b:Bool):ℝ:=if b then 1/2 else -(1/2)
def copySite(L M:ℕ)(i:Copies M):ℝ:=centerAt L M i.1.2.val+sideOffset i.1.1+Tperiod L*i.2
lemma copy_at {L M:ℕ}[NeZero M](hl:0<L)(i:Copies M):
 idealSite ((M:ℝ)/L) ((3/4)*mesh L M) ((copiesEquiv M).symm i)=copySite L M i:=by
 obtain ⟨⟨b,j⟩,k⟩:=i
 change tauSite _ b-2*π/((M:ℝ)/L)*(-((k*(M:ℤ)+(j.val:ℤ)):ℤ):ℤ)=_
 have mp:(M:ℝ)≠0:=by exact_mod_cast NeZero.ne M
 have lp:(L:ℝ)≠0:=by exact_mod_cast hl.ne'
 cases b <;> dsimp[tauSite,copySite,centerAt,sideOffset,mesh,Tperiod] <;>push_cast <;>field_simp <;>ring
lemma copy_profile(b:Bool){L n:ℕ}(l:0<L)(A:ℕ→ℝ)(x:ℝ)(k:ℤ):
 profile b L n A (x+Tperiod L*k)=profile b L n A x:=by
 apply Finset.sum_congr rfl;intro j _
 have e:(j/L:ℝ)*(x+Tperiod L*k)=(j/L:ℝ)*x+((j:ℤ)*k:ℤ)*(2*π):=by
    dsimp[Tperiod];push_cast;field_simp <;>ring
 rw[e];cases b
 · exact congrArg (fun c:ℝ=>A j*c) (cos_add_int_mul_two_pi _ ((j:ℤ)*k))
 · exact congrArg (fun s:ℝ=>A j*s) (sin_add_int_mul_two_pi _ ((j:ℤ)*k))
#print axioms copy_at
#print axioms copy_profile
end
end SphericalDesigns.Mask.Tail
