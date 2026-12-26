import SphericalDesigns.Box954.FirstOrders.All
import SphericalDesigns.Box954.ProperMultiples
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
open Real Finset SphericalDesigns.Polar
noncomputable section
set_option maxRecDepth 8192
set_option maxHeartbeats 850000
open FirstOrders

def tag(m:Nat):Nat:=small.toList.idxOf m
def firstActive(m:Nat):Bool:=small.toList.contains m
theorem table_correct(d:Fin 18):tag small[d.val]! = d.val ∧ firstActive small[d.val]! = true :=by
  revert d;decide +kernel
theorem first_support(i:Slot){m:ℕ}(pos:0<m)(lt:m<160)(act:pop i=m):
  level i.1.val=tag m ∧ firstActive m=true:=by
  obtain ⟨j,b⟩:=i
  have a:=all_shapes j
  unfold shape at a
  dsimp only at a
  by_cases h:level j.val <18
  · rw[if_pos h] at a
    have eq:m=small[level j.val]! :=by
      cases b
      · change qB j.val=m at act
        have hB:=a.2
        split_ifs at hB with z
        · omega
        · exact act.symm.trans hB
      · change qA j.val=m at act
        exact act.symm.trans a.1
    rw[eq]
    exact ⟨(table_correct ⟨_,h⟩).1.symm,(table_correct ⟨_,h⟩).2⟩
  · rw[if_neg h] at a
    cases b
    · change qB j.val=m at act
      omega
    · change qA j.val=m at act
      omega

lemma two_folds(d:Nat): (∑j:Fin 504,if level j.val=d then 1 else 0) ≤ 2 :=by
  by_cases h:d≤503
  · let a:Fin 504:=⟨d,by omega⟩
    let b:Fin 504:=⟨503-d,by omega⟩
    calc
      _ ≤ ∑j:Fin 504, ((if j=a then 1 else 0)+(if j=b then 1 else 0)) :=by
        apply sum_le_sum; intro j _
        by_cases z:level j.val=d
        · rw [if_pos z];unfold level at z
          have eq:j=a ∨ j=b:=by
            by_cases h':j.val≤503-j.val
            · left;apply Fin.ext;dsimp[a];simpa only [min_eq_left h'] using z
            · right;apply Fin.ext;dsimp[b];rw[min_eq_right (by omega)] at z;omega
          rcases eq with rfl|rfl <;> simp_all
        · simp[z]
      _ = 2:=by simp[sum_add_distrib]
  · have z(j:Fin 504):level j.val≠d:=by unfold level;omega
    simp[z]

def firstWeight(i:Slot)(m:Nat):Nat:=if pop i=m then m else 0
theorem first_population {m:ℕ}(pos:0<m)(lt:m<160): (∑i:Slot,firstWeight i m)≤4*m:=by
  have each(j:Fin 504)(b:Bool):firstWeight (j,b) m ≤(if level j.val=tag m then 1 else 0)*m:=by
    by_cases h:pop (j,b)=m
    · simp[firstWeight,h,(first_support (j,b) pos lt h).1]
    · simp[firstWeight,h]
  have c:=two_folds (tag m)
  rw[Fintype.sum_prod_type]
  calc
    _ ≤ ∑j:Fin 504,( (if level j.val=tag m then 1 else 0)*m+(if level j.val=tag m then 1 else 0)*m):=by
      apply sum_le_sum;intro j _;simp only[Fintype.sum_bool];exact add_le_add (each j _) (each j _)
    _ = 2*((∑j:Fin 504,if level j.val=tag m then 1 else 0)*m):=by rw[sum_add_distrib,←sum_mul];omega
    _ ≤ 4*m:=by nlinarith only[Nat.mul_le_mul_right m c]

theorem first_absence(q:chartCell){m:ℕ}(pos:0<m)(lt:m<160)(absent:firstActive m=false)(l:ℕ):
  firstPart q m l=0:=by
  apply sum_eq_zero;intro i _
  have no:pop i≠m:=by intro h; have bad:=(first_support i pos lt h).2; simp_all
  simp[no]
#print axioms first_population
#print axioms first_absence
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
