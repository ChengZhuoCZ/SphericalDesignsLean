import SphericalDesigns.Box954.ZonePrefix
import Mathlib.Tactic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 1200000
theorem preStep(c p n i:Nat)(h:goodCell c n i=true):
 preZone c p n (i+1)=(if zoneMem ((i:Int)-125) p then preZone c p n i+absI (kfun c n ((i:Int)-125)) else preZone c p n i):=by
 have a:=of_decide_eq_true h
 change preAbs c n (i+1)=preAbs c n i+absI (kfun c n ((i:Int)-125)) at a
 let v:=absI (kfun c n ((i:Int)-125))
 have clip(b:Nat):preAbs c n (min (i+1) b)=preAbs c n (min i b)+(if i<b then v else 0):=by
  by_cases w:i<b
  · simpa [Nat.min_eq_left (by omega : i+1  ≤  b),Nat.min_eq_left (Nat.le_of_lt w),w,v] using a
  · simp [Nat.min_eq_right (by omega : b  ≤  i+1),Nat.min_eq_right (by omega : b  ≤  i),w]
 have eq0:((i:Int)-125).natAbs ≤ 10  ↔  115 ≤ i  ∧  i<136:=by omega
 have eq1:10<((i:Int)-125).natAbs  ↔  i<115 ∨ 136 ≤ i:=by omega
 have eq2:(i:Int)-125<0  ↔  i<125:=by omega
 have eq3:(i:Int)-125< -11  ↔  i<114:=by omega
 have aa:preAbs c n (i+1)=preAbs c n i+v:=a
 unfold preZone zoneMem
 simp only[eq0,eq1,eq2,eq3,clip,aa]
 change _ = if _ then _+v else _
 have z115:(115 ≤ i) ↔ ¬ i<115:=by omega
 have z136:(136 ≤ i) ↔ ¬ i<136:=by omega
 by_cases p0:p=0
 · simp only[if_pos p0]
   by_cases u:i<115 <;>by_cases t:i<136 <;>
     simp only[z115,z136,u,t,not_true_eq_false,not_false_eq_true,
      and_true,true_and,and_false,false_and,↓reduceIte,decide_true,decide_false,Bool.false_eq_true] <;>omega
 · simp only[if_neg p0];by_cases p1:p=1
   · simp only[if_pos p1]
     by_cases u:i<115 <;>by_cases t:i<136 <;>
       simp only[z115,z136,u,t,not_true_eq_false,not_false_eq_true,
         or_true,true_or,or_false,false_or,↓reduceIte,decide_true,decide_false,Bool.false_eq_true] <;>omega
   · simp only[if_neg p1];by_cases p2:p=2
     · simp only[if_pos p2];by_cases x:i<125 <;>simp only[x,↓reduceIte,decide_true,decide_false,Bool.false_eq_true] <;> omega
     · simp only[if_neg p2];by_cases x:i<114 <;>simp only[x,↓reduceIte,decide_true,decide_false,Bool.false_eq_true] <;> omega
theorem zoneFromSteps(c p n:Nat)(Z:preAbs c n 0=0)
 (step:∀i:Fin 250,goodCell c n i.val=true)(last:preZone c p n 250=zoneAmt c p n):zoneWord c p n=zoneAmt c p n:=by
 let fn:=fun (b:Int)(v:Nat)=>if zoneMem ((v:Int)-125) p then b+absI (kfun c n ((v:Int)-125)) else b
 have prefix_fold (t:Nat)(ht:t ≤ 250):(List.range t).foldl fn 0=preZone c p n t:=by
  induction t with
  |zero=>simp [preZone,Z]
  |succ t ih=>rw[List.range_succ,List.foldl_append];change fn ((List.range t).foldl fn 0) t=_
              rw[ih (by omega)];exact (preStep _ _ _ _ (step ⟨t,by omega⟩)).symm
 exact (prefix_fold 250 (Nat.le_refl _)).trans last
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
