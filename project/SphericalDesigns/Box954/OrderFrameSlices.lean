import SphericalDesigns.Box954.LongitudeFrame
import SphericalDesigns.Box954.SixFrameCriterion
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
open scoped ComplexConjugate RealInnerProductSpace
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
def slice (k:Fin 953)(y:OscRows 953):OscRows 953:=WithLp.toLp 2 (fun i=>
 if orderKey ⟨i.1,i.2.1⟩=k then y i else 0)
def cut (k:Fin 953)(a:OrderSlot→ℂ)(i:OrderSlot):ℂ:=if orderKey i=k then a i else 0
def unsignedKey (u:Fin 953⊕Fin 953):Fin 953:=u.elim id id
lemma slice_read(k:Fin 953)(y:OscRows 953)(i:OrderSlot):
 complexTest (slice k y) i.1 i.2=if orderKey i=k then complexTest y i.1 i.2 else 0:=by
 by_cases h:orderKey i=k <;>simp only[h,if_true,if_false] <;>
  apply Complex.ext <;> simp[complexTest,slice,h]
lemma full_cut (q:chartCell)(y:OscRows 953)(j:Fin 504)(b d:Bool)(k:Fin 953):
 fullCoeff q (slice k y) j b d=cut k (fullCoeff q y j b d):=by
 funext i;unfold fullCoeff cut;dsimp only;rw[slice_read];split <;>simp
lemma tail_cut (q:chartCell)(y:OscRows 953)(j:Fin 504)(d:Bool)(k:Fin 953):
 tailCoeff q (slice k y) j d=cut k (tailCoeff q y j d):=by
 unfold tailCoeff;split_ifs
 · funext i;simp[cut]
 · exact full_cut ..
lemma unsigned_cut (k:Fin 953)(a:OrderSlot→ℂ)(i:Fin 953):
 unsignedRows (cut k a) i=if i=k then unsignedRows a i else 0:=by
 unfold unsignedRows groupAmp
 by_cases e:i=k
 · rw[if_pos e];apply sum_congr rfl;intro j hj;simp[cut,((mem_filter.mp hj).2.trans e)]
 · rw[if_neg e];apply sum_eq_zero;intro j hj
   have hjk:orderKey j≠k:=fun v=>e ((mem_filter.mp hj).2.symm.trans v)
   rw[cut,if_neg hjk]
lemma signed_cut(k:Fin 953)(a:OrderSlot→ℂ)(u:Fin 953⊕Fin 953):
 signedAmp (unsignedRows (cut k a)) u=if unsignedKey u=k then signedAmp (unsignedRows a) u else 0:=by
 cases u with
 |inl i=>by_cases e:i=k <;>simp[unsignedKey,signedAmp,unsigned_cut,e]
 |inr i=>by_cases e:i=k <;>simp[unsignedKey,signedAmp,unsigned_cut,e]
lemma lane_cut(b:Bool)(N:ℕ)(r:ℤ)(a c:OrderSlot→ℂ)(k:Fin 953)(u:Fin 953⊕Fin 953):
 jointLane b N r (cut k a) (cut k c) u=if unsignedKey u=k then jointLane b N r a c u else 0:=by
 by_cases h:unsignedKey u=k <;>simp[jointLane,signed_cut,h]
lemma cost_partition(b:Bool)(N:ℕ)(r:ℤ)(a c:OrderSlot→ℂ)(w:(Fin 953⊕Fin 953)→ℝ):
 (∑k:Fin 953,∑u∈signedBin N r,w u*‖jointLane b N r (cut k a) (cut k c) u‖^2)=
 ∑u∈signedBin N r,w u*‖jointLane b N r a c u‖^2:=by
 rw[sum_comm];apply sum_congr rfl;intro u _
 rw[←mul_sum];congr 1
 have z:∀k:Fin 953,‖jointLane b N r (cut k a) (cut k c) u‖^2=
   if unsignedKey u=k then ‖jointLane b N r a c u‖^2 else 0:=by intro k;rw[lane_cut];split <;>simp
 simp[z]
lemma signed_partition(N:ℕ)(r:ℤ)(a c:OrderSlot→ℂ)(w v:(Fin 953⊕Fin 953)→ℝ):
 (∑k:Fin 953,signedLower N r (cut k a) (cut k c) w v)=signedLower N r a c w v:=by
 simp only[signedLower,←mul_sum,sum_add_distrib,cost_partition]
lemma price_partition(N d:ℕ)[NeZero N](r:ZMod N)(a c:OrderSlot→ℂ)(b:Bool):
 (∑k:Fin 953,price N d r (cut k a) (cut k c) b)=price N d r a c b:=by
 by_cases h:r=0 <;>simp[price,h,signed_partition]
lemma budget_partition(N d:ℕ)(a b c f:OrderSlot→ℂ):
 (∑k:Fin 953,pairBudget N d (cut k a) (cut k b) (cut k c) (cut k f))=pairBudget N d a b c f:=by
 by_cases h:N=0
 · simp[h,pairBudget]
 · letI:NeZero N:=⟨h⟩
   simp only[pairBudget,dif_neg h,←mul_sum]
   congr 1;rw[sum_comm];apply sum_congr rfl;intro r _;rw[sum_add_distrib,price_partition,price_partition]
lemma group_partition(q:chartCell)(y:OscRows 953)(j:Fin 504):
 (∑k:Fin 953,groupFrame q (slice k y) j)=groupFrame q y j:=by
 simp only[groupFrame,full_cut,tail_cut,budget_partition]
lemma mode_parseval(y:OscRows 953):(∑k:Fin 953,‖slice k y‖^2)=‖y‖^2:=by
 simp_rw[test_norm]
 rw[sum_comm];apply sum_congr rfl;intro i _
 rw[sum_comm];apply sum_congr rfl;intro m _
 simp_rw[slice_read (i:=⟨i,m⟩)]
 have z(k:Fin 953):‖if orderKey ⟨i,m⟩=k then complexTest y i m else 0‖^2=if orderKey ⟨i,m⟩=k then ‖complexTest y i m‖^2 else 0:=by split <;>simp
 simp[z]
/-- Only pure single-order estimates for the explicitly signed radial forms
are required. Mixed-order cancellation of the true Jacobian is already
paid for by the residue decomposition and cannot invalidate this step. -/
theorem from_radial_and_six
 (radial:∀(q:chartCell)(y:OscRows 953)(k:Fin 953),(17/10000:ℝ)*‖slice k y‖^2≤∑j,groupFrame q (slice k y) j)
 (sixDual:∀(q:chartCell)(y:OscRows 953),⟪y,sixVector q⟫≤(34/1000)*Real.sqrt (actualFrame q y)):
 HasSquareDesign 953:=by
 apply from_six_actual _ sixDual
 intro q y
 have r:=sum_le_sum (s:=univ) (fun k _=>radial q y k)
 rw[←mul_sum,mode_parseval,sum_comm] at r
 simp only[group_partition] at r
 exact r.trans (physical_longitude_lower q y)
#print axioms from_radial_and_six
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
