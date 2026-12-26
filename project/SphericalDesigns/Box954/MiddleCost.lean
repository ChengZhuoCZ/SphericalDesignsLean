import SphericalDesigns.Box954.GuardBudget
import SphericalDesigns.Box954.Dual.Linear
import SphericalDesigns.Box954.RealZones
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Kernel.Characteristic.Direct954 SourceSolve Full ExactWordConvolution
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 65536
def wReal(r:Fin 116)(s:Bool)(j:ℕ):ℤ:=
 mux*cfun (rowC r.val) (classIx s) ((rowD r.val:ℤ)-(j:ℤ))-
 muls[r.val]!*cfun 1 (classIx s) (-(j:ℤ))
lemma inc_as_sum(r:Fin 116):
 income (rowC r.val) (rowD r.val) muls[r.val]!
 =∑i∈range (rowD r.val+1),((wReal r true (i+125)).natAbs+(wReal r false (i+125)).natAbs:ℤ):=by
 unfold income
 rw[Nat.min_eq_left (by unfold rowD;omega)]
 let f:=fun i:ℕ=>(List.range 2).foldl (fun (a:ℤ) s=>a+
    absI (mux*cfun (rowC r.val) s ((rowD r.val:ℤ)-(i+125:ℕ))-muls[r.val]!*cfun 1 s (-(i+125:ℕ)))) 0
 change (List.range (rowD r.val+1)).foldl (fun a i=>a+f i) 0=_
 rw[additive_fold,zero_add,range_sum];apply sum_congr rfl;intro i _
 unfold f wReal classIx
 rw[show List.range 2=[0,1] by decide]
 simp only[List.foldl_cons,List.foldl_nil,absI,zero_add,↓reduceIte] <;>rfl
def outsideInput(s:Bool)(u:Node→ℝ)(j:ℕ):ℝ:=if h:j<505 then
 let a:=given (g:=middle 4) s ⟨j,by rw[g_id];exact h⟩
 sgn a*u a else 0
lemma outside_abs(s:Bool)(u:Node→ℝ)(j:ℕ):|outsideInput s u j|≤‖u‖:=by
 unfold outsideInput;split_ifs
 · rw[abs_mul,abs_sgn,one_mul];rw[←Real.norm_eq_abs];exact norm_le_pi_norm u _
 · rw[abs_zero];exact norm_nonneg _
def middleAction(r:Fin 116)(u:Node→ℝ):ℝ:=
 (∑i∈range (rowD r.val+1),((wReal r true (i+125):ℝ)*outsideInput true u (i+125)+
 (wReal r false (i+125):ℝ)*outsideInput false u (i+125)))/(ss*mux:ℝ)
lemma middle_op_bound(r:Fin 116)(u:Node→ℝ):|middleAction r u|≤(midQ r.val:ℝ)*‖u‖:=by
 unfold middleAction midQ
 rw[abs_div,abs_of_pos (by norm_num[ss,mux]:(0:ℝ)<ss*mux)]
 push_cast
 rw[div_mul_eq_mul_div,inc_as_sum,Int.cast_sum,Finset.sum_mul]
 apply div_le_div_of_nonneg_right _ (by norm_num[ss,mux])
 apply (abs_sum_le_sum_abs ..).trans;apply sum_le_sum;intro i _
 apply (abs_add_le ..).trans
 rw[Int.cast_add,add_mul,abs_mul,abs_mul]
 have one(s:Bool):|(wReal r s (i+125):ℝ)| * |outsideInput s u (i+125)|≤
   |(wReal r s (i+125):ℝ)| * ‖u‖:=mul_le_mul_of_nonneg_left (outside_abs ..) (abs_nonneg _)
 simpa only[Int.cast_natAbs,Int.cast_abs] using add_le_add (one true) (one false)
theorem all_middle_ignored_cost(r:Fin 116)(u:Node→ℝ){z s}
 (h:NearPartial.guardedWith r.val z s=true)(bd:‖u‖≤295/100*(ext:ℝ)):|middleAction r u|≤1/10^5:=
 middle_room h bd (middle_op_bound r u)
#print axioms all_middle_ignored_cost
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
