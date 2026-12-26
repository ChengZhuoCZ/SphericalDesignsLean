import SphericalDesigns.Direct954.TightData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset Real
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 7000
def fullL(r:Bool):ℤ:=∑n:Fin 250,(|center n r true|+|center n r false|)
lemma fullL_valid(r:Bool):100*fullL r≤635*2^48:=by
 have h:∀r:Bool,100*fullL r≤635*2^48:=by decide +kernel
 exact h r
theorem bank_row_l1(r:Bool):
 (∑n:Fin 250,(|cm r true ((n:ℤ)-125)|+|cm r false ((n:ℤ)-125)|))<7:=by
 have atn(n:Fin 250)(c:Bool):|cm r c ((n:ℤ)-125)| ≤ (|(center n r c:ℝ)|+2)/2^48:=by
  have h:=approximate n (all_valid n) r c
  change |cm r c ((n:ℤ)-125)-(center n r c:ℝ)/2^48|≤2/2^48 at h
  have u:=abs_add_le (cm r c ((n:ℤ)-125)-(center n r c:ℝ)/2^48) ((center n r c:ℝ)/2^48)
  rw[sub_add_cancel,abs_div,abs_of_pos (by positivity:0<(2:ℝ)^48)] at u
  linarith only [u,h]
 have w(r:Bool):((fullL r:ℤ):ℝ)=∑n:Fin 250,(|(center n r true:ℝ)|+|(center n r false:ℝ)|):=by
  unfold fullL;push_cast;rfl
 calc
  _ ≤ ∑n:Fin 250, ((|(center n r true:ℝ)|+|(center n r false:ℝ)|+4)/2^48):=by
   apply sum_le_sum;intro n _;linarith only[atn n true,atn n false]
  _ < _:=by
   rw[←sum_div,sum_add_distrib,←w,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
   have v:=Int.cast_le (R:=ℝ) |>.mpr (fullL_valid r)
   push_cast at v;norm_num at v ⊢;linarith only[v]
#print axioms bank_row_l1
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
