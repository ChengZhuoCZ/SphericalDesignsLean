import SphericalDesigns.Box954.PhysicalBounds
import SphericalDesigns.Box954.PulseRecenter
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Transition.Geom
noncomputable section
set_option maxHeartbeats 1200000
def nearIx(c:Bool)(d:Fin 58):Fin 116:=⟨if c then d.val else 58+d.val,by split <;>omega⟩
lemma nearC(c:Bool)(d:Fin 58):decide ((nearIx c d).val<58)=c:=by
 cases c <;>simp only[nearIx,Bool.false_eq_true,↓reduceIte,Fin.val_mk] <;>simp <;>omega
lemma nearD(c:Bool)(d:Fin 58):myD (nearIx c d)=d:=by
 apply Fin.ext;cases c <;>dsimp[myD,nearIx,rowD] <;>omega
lemma zero_interval:(rangeNearQ 58).1=0 ∧ (rangeNearQ 58).2=0:=by decide +kernel
lemma assembled_box(x:Bool→Fin 504→ℝ)
 (near:∀(r:Fin 116)(s:Bool),let v:=x (decide (r.val<58)) (loc s (myD r))
    (r.val=58 ∧ v=0) ∨ (((rangeNearQ r.val).1:ℝ)<v ∧ v<((rangeNearQ r.val).2:ℝ)))
 (far:∀(c:Bool)(j:Fin 504),58≤j.val→j.val≤445→
   ((rangeB (classIx c) (min j.val (min (503-j.val) 125))).1:ℝ)<x c j ∧
   x c j<((rangeB (classIx c) (min j.val (min (503-j.val) 125))).2:ℝ)):
 ∀j:Fin 504,(atRing (Tables.grid sourceIndex) (distIx j)).represented (x true j) (x false j):=by
 intro j
 have coord(c:Bool):((rangeB (classIx c) (distIx j).val).1:ℝ)≤x c j ∧
     x c j≤((rangeB (classIx c) (distIx j).val).2:ℝ):=by
  by_cases h:58≤j.val ∧ j.val≤445
  · have f:=far c j h.1 h.2
    have q:(distIx j).val=min j.val (min (503-j.val) 125):=by unfold distIx Fast.lev;simp only[Fin.val_mk];omega
    rw[q];exact ⟨f.1.le,f.2.le⟩
  let d:Fin 58:=⟨(distIx j).val,by change min 125 (min j.val (503-j.val))<58;omega⟩
  let s:=decide (252≤j.val)
  have J:loc s d=j:=by
    apply Fin.ext;unfold loc s d distIx Fast.lev;split <;>simp_all only[decide_eq_true_eq,Fin.val_mk] <;>omega
  let r:=nearIx c d
  have out:=near r s
  dsimp only at out
  rw[nearC,nearD,J] at out
  have eq:rangeNearQ r.val=rangeB (classIx c) (distIx j).val:=by
    change rangeB (rowC r.val) (myD r).val=_
    rw[nearD];congr 1;cases c <;>simp [r,nearIx,rowC,classIx] <;>omega
  rw[←eq]
  rcases out with ⟨z,v⟩|⟨lo,hi⟩
  · rw[z,v,zero_interval.1,zero_interval.2];norm_num
  · exact ⟨lo.le,hi.le⟩
 have X:=coord true
 have Y:=coord false
 exact same_physical_bounds (distIx j) _ _ X.1 X.2 Y.1 Y.2
#print axioms assembled_box
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
