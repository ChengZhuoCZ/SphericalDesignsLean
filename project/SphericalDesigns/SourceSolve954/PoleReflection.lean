import SphericalDesigns.SourceSolve954.AnchorFactors
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Full Finset EndpointMatrix
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 22000
/-- Physical latitudes 0,…,503, located at (j+3/4)π/(504+1/2). -/
abbrev PhysicalSite:=Fin 504
def reflSite (j:PhysicalSite):PhysicalSite:=⟨503-j.val,by omega⟩
lemma reflSite_id(j:PhysicalSite):reflSite (reflSite j)=j:=by apply Fin.ext;dsimp[reflSite];omega
def other(i:Node):Node:=given (sector i) ⟨504-site i,by have m:=g_id;omega⟩
lemma other_site(i:Node):site (other i)=504-site i:=(given_inverse ..).2
lemma other_sector(i:Node):sector (other i)=sector i:=(given_inverse ..).1
lemma other_id(i:Node):other (other i)=i:=by
 apply distinct_coords
 · rw[other_sector,other_sector]
 · rw[other_site,other_site];have m:=smax i;omega
def otherPerm:Equiv.Perm Node:=⟨other,other,other_id,other_id⟩
def flipK(k:ℤ):ℤ:=-k-1
def reflK:Equiv.Perm ℤ:=⟨flipK,flipK,fun k=>by simp[flipK],fun k=>by simp[flipK]⟩
def orient(i:Node):ℝ:=sgn (other i)*sgn i*poleSign (sector i)
theorem orient_other(i:Node):orient (other i)=orient i:=by simp[orient,other_id,other_sector,mul_comm]
lemma ss(i:Node):sgn i*sgn i=1:=by have h:=sq_abs (sgn i);rw[abs_sgn] at h;nlinarith
lemma ps(c:Bool):poleSign c*poleSign c=1:=by cases c <;>norm_num[poleSign]
lemma os(i:Node):orient i*orient i=1:=by
 unfold orient;calc
  _=(sgn (other i)*sgn (other i))*(sgn i*sgn i)*(poleSign (sector i)*poleSign (sector i)):=by ring
  _=1:=by rw[ss,ss,ps];ring
theorem hit_reflected(i j:Node)(k:ℤ):hits (other i) (other j) (flipK k)↔hits i j k:=by
 unfold hits;rw[p_id,other_site,other_site,Nat.cast_sub (smax i),Nat.cast_sub (smax j)]
 have id:flipK k+((504:ℕ):ℤ)-site i+(504-(site j:ℤ))+1=1009-(k+site i+site j+1):=by unfold flipK;push_cast;ring
 have id':flipK k+(((504:ℕ):ℤ)-(site i:ℤ))+(((504:ℕ):ℤ)-(site j:ℤ))+1=1009-(k+site i+site j+1):=by unfold flipK;push_cast;ring
 rw[id'];constructor
 · intro h;have H:=dvd_sub (dvd_refl (1009:ℤ)) h;simp only[sub_sub_cancel] at H;exact H
 · intro h;exact dvd_sub (dvd_refl _) h
theorem mirror_matrix(i j:Node):physicalA 4 (other i) (other j)=orient i*orient j*physicalA 4 i j:=by
 unfold physicalA
 rw[←reflK.tsum_eq (fun k=>genuinePart 4 (other i) (other j) k),←tsum_mul_left]
 apply tsum_congr;intro k
 change genuinePart 4 (other i) (other j) (flipK k)=_
 unfold genuinePart;simp only[hit_reflected,other_sector]
 by_cases h:hits i j k
 · simp only[h,if_true];rw[show flipK k= -k-1 from rfl,real_flip];unfold orient
   calc
    _ = (sgn (other i)*sgn (other j)*(poleSign (sector i)*poleSign (sector j)*realCoef 4 (sector i) (sector j) k))*(sgn i*sgn i)*(sgn j*sgn j):=by rw[ss,ss];ring
    _ = _:=by ring
 · simp[h]
def mirror(u:Node→ℝ)(i:Node):ℝ:=orient i*u (other i)
theorem replace_commutes (u:Node→ℝ)(i:Node):op (physicalA 4) (mirror u) i=mirror (op (physicalA 4) u) i:=by
 simp only[op_eval,mirror,mul_sum]
 rw[←Equiv.sum_comp otherPerm (fun j=>physicalA 4 i j*(orient j*u (other j)))]
 apply sum_congr rfl;intro j _
 change physicalA 4 i (other j)*(orient (other j)*u (other (other j)))=_
 rw[other_id,orient_other,←other_id i,mirror_matrix,other_id,orient_other]
 calc
  _=orient i*(physicalA 4 (other i) j*u j)*(orient j*orient j):=by ring
  _ = _:=by rw[os];ring
theorem operator_commutes (u:Node→ℝ):trueOperator 4 (mirror u)=mirror (trueOperator 4 u):=by
 funext i
 simp only[trueOperator,op_sub,op_one,ContinuousLinearMap.sub_apply,ContinuousLinearMap.id_apply,Pi.sub_apply,replace_commutes]
 change orient i*u (other i)-orient i*(op (physicalA 4) u (other i))=orient i*(u (other i)-op (physicalA 4) u (other i));ring
#print axioms operator_commutes
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
