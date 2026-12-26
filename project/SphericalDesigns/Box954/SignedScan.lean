import SphericalDesigns.Box954.Tests
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Tactic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
noncomputable section
set_option maxHeartbeats 650000
/-- Integer units throughout. The uncertainty of the motion for a site
is paid against its own weight; all sites share a single total budget. -/
def covered (a:Low)(x z e:ℝ):Prop:=
 (a.lo:ℝ)≤x ∧ x≤(a.hi:ℝ) ∧ |z|≤(a.mot:ℝ)*e
theorem covered_zero{e:ℝ}:covered {} 0 0 e:=by simp[covered]
theorem covered_cell(q:Int)(v:Triple)(n:Nat)(a:Low){x z e y h:ℝ}
 (H:covered a x z e)(lo:(unp v.1 n:ℝ)≤y)(hi:y≤(unp v.2.1 n:ℝ))
 (err:|h|≤(unp v.2.2 n:ℝ)*e):
 covered (addCell q v n a) (x+q*y) (z+q*h) e:=by
 rcases H with ⟨l,u,m⟩
 have p:(q.natAbs:ℝ)=|(q:ℝ)|:=by simp only[Int.cast_natAbs,Int.cast_abs]
 have a0:=mul_le_mul_of_nonneg_left err (abs_nonneg (q:ℝ))
 have nw:=abs_add_le z ((q:ℝ)*h)
 rw[abs_mul] at nw
 unfold covered addCell
 push_cast
 refine ⟨?_,?_,by nlinarith only[nw,a0,m]⟩
 · apply add_le_add l
   by_cases pq:0≤(q:ℝ)
   · exact (min_le_left ..).trans (mul_le_mul_of_nonneg_left lo pq)
   · exact (min_le_right ..).trans (mul_le_mul_of_nonpos_left hi (le_of_not_ge pq))
 · apply add_le_add u
   by_cases pq:0≤(q:ℝ)
   · exact (mul_le_mul_of_nonneg_left hi pq).trans (le_max_right ..)
   · exact (mul_le_mul_of_nonpos_left lo (le_of_not_ge pq)).trans (le_max_left ..)
theorem covered_blend(a b:Low){x z e y h f:ℝ}
 (A:covered a x z e)(B:covered b y h f)(p:0≤e)(q:0≤f):
 covered (blend a b) (x+y) (z+h) (e+f):=by
 rcases A with ⟨al,au,am⟩;rcases B with ⟨bl,bu,bm⟩
 unfold covered blend;push_cast
 refine ⟨add_le_add al bl,add_le_add au bu,?_⟩
 rw[mul_add];apply (abs_add_le ..).trans
 exact add_le_add (am.trans (mul_le_mul_of_nonneg_right (le_max_left ..) p))
   (bm.trans (mul_le_mul_of_nonneg_right (le_max_right ..) q))
def realTotal {I:Type*}(L:List I)(f:I→ℝ):ℝ:=(L.map f).sum
theorem covered_local (q:Nat→Int)(v:Triple)(L:List Nat)(y h:Nat→ℝ){w:ℝ}
 (lo:∀n∈L,(unp v.1 n:ℝ)≤y n)(hi:∀n∈L,y n≤(unp v.2.1 n:ℝ))
 (er:∀n∈L,|h n|≤(unp v.2.2 n:ℝ)*w)(a:Low){x z:ℝ}(start:covered a x z w):
 covered (L.foldl (fun b n=>addCell (q n) v n b) a)
 (x+realTotal L (fun n=>(q n:ℝ)*y n)) (z+realTotal L (fun n=>(q n:ℝ)*h n)) w:=by
 induction L generalizing a x z with
 | nil=>simpa [realTotal] using start
 | cons n t ih=>
    have A:=covered_cell (q n) v n a start (lo n (by simp)) (hi n (by simp)) (er n (by simp))
    have B:=ih (fun n m=>lo n (by simp[m])) (fun n m=>hi n (by simp[m])) (fun n m=>er n (by simp[m])) _ A
    simpa only[List.foldl_cons,realTotal,List.map_cons,List.sum_cons,add_assoc] using B
theorem covered_scan (L:List Nat)(v:Nat→Low)(y h w:Nat→ℝ)
 (p:∀n∈L,0≤w n)(G:∀n∈L,covered (v n) (y n) (h n) (w n))
 (a:Low){x z e:ℝ}(ep:0≤e)(start:covered a x z e):
 covered (L.foldl (fun b n=>blend b (v n)) a)
 (x+realTotal L y) (z+realTotal L h) (e+realTotal L w):=by
 induction L generalizing a x z e with
 | nil=>simpa [realTotal] using start
 | cons n t ih=>
   have v0:=p n (by simp)
   have A:=covered_blend a (v n) start (G n (by simp)) ep v0
   have B:=ih (fun i hi=>p i (by simp[hi])) (fun i hi=>G i (by simp[hi])) _ (add_nonneg ep v0) A
   simpa only[List.foldl_cons,realTotal,List.map_cons,List.sum_cons,add_assoc] using B
def localV (side:Bool)(j:Nat):Triple:=cells[if side then 503-j else j]!
/-- Exact meaning of the low, high and motion fields used by the final tight
116 combined rows.  The shared uncertain z,y source is multiplied ONCE by the
signed total coefficient; taking absolute values on the three kernels separately
would give a different bound. -/
theorem actual_scan(c d:Nat)(μ:Int)(zz:Array Nat)(side:Bool)(y h:Nat→Nat→ℝ)(w:Nat→ℝ)
 (p:∀j∈List.range (d+126),0≤w j)
 (lo:∀j∈List.range (d+126),∀n∈List.range 15,(unp (localV side j).1 n:ℝ)≤y j n)
 (hi:∀j∈List.range (d+126),∀n∈List.range 15,y j n≤(unp (localV side j).2.1 n:ℝ))
 (er:∀j∈List.range (d+126),∀n∈List.range 15,|h j n|≤(unp (localV side j).2.2 n:ℝ)*w j):
 let atRow:=(fun (F:Nat→Nat→ℝ) j=>realTotal (List.range 15) (fun n=>(termQ c d μ zz j n:ℝ)*F j n))
 covered (closeLow c d μ zz side) (realTotal (List.range (d+126)) (atRow y))
  (realTotal (List.range (d+126)) (atRow h)) (realTotal (List.range (d+126)) w):=by
 let row:=(fun (F:Nat→Nat→ℝ) j=>realTotal (List.range 15) (fun n=>(termQ c d μ zz j n:ℝ)*F j n))
 have g:∀j∈List.range (d+126),covered (nearCell c d μ zz side j) (row y j) (row h j) (w j):=by
  intro j hj
  simpa only[nearCell,localV,zero_add,row] using
   (covered_local (termQ c d μ zz j) (localV side j) (List.range 15) (y j) (h j)
    (lo j hj) (hi j hj) (er j hj) {} (x:=0) (z:=0) covered_zero)
 simpa only[zero_add,closeLow,row] using
   (covered_scan (List.range (d+126)) (nearCell c d μ zz side) (row y) (row h) w p g {}
     (e:=0) (le_refl _) (x:=0) (z:=0) covered_zero)
theorem monotone_motion (l:List Nat)(v:Nat→Low)(a:Low):
 a.mot≤(l.foldl (fun t j=>blend t (v j)) a).mot:=by
 induction l generalizing a with
 |nil=>simp
 |cons n t ih=>
   exact (le_max_left a.mot (v n).mot).trans (ih (blend a (v n)))
theorem close_nonnegative(c d:Nat)(μ:Int)(zz:Array Nat)(side:Bool):0≤(closeLow c d μ zz side).mot:=
 monotone_motion _ (nearCell c d μ zz side) {}
theorem with_budget(a:Low){x z e:ℝ}(C:covered a x z e)(b:e≤1)(p:0≤a.mot):
 (a.lo:ℝ)-a.mot≤x+z ∧ x+z≤(a.hi:ℝ)+a.mot:=by
 rcases C with ⟨l,u,m⟩
 have hp:0≤(a.mot:ℝ):=by exact_mod_cast p
 have cap:|z|≤a.mot:=m.trans (by simpa only[mul_one] using mul_le_mul_of_nonneg_left b hp)
 have w:=abs_le.mp cap
 constructor <;> linarith only[l,u,w.1,w.2]
#print axioms actual_scan
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
