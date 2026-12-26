import SphericalDesigns.Direct954.SourceAlgebra
import SphericalDesigns.Direct954.Matrix
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open Finset EndpointMatrix Real
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 5000
def Qint:Matrix I250 I250 ℤ:=fun i j=>coeffQ i j
def Qm:Matrix I250 I250 ℝ:=realM Qint sq0
def Tm:Matrix I250 I250 ℝ:=realM tint sc
lemma EqT(i j:I250):tint i j=cellT i j:=by
 unfold tint cellT diag di d block sc
 simp only[Fin.ext_iff]
lemma EqR(i j:I250):
 (1-Qm*Tm) i j=(rowWord i j:ℝ)/(sc*sq0:ℤ):=by
 rw[raw_residual];unfold Qm Tm realM Qint
 simp only[Matrix.sub_apply,Matrix.mul_apply, Matrix.one_apply, Int.cast_sub,Int.cast_mul,Int.cast_sum,EqT]
 by_cases e:i=j
 · simp only[if_pos e,di,Fin.ext_iff.mp e,if_true,Int.cast_one]
   have sqn:(sq0:ℝ)≠0:=by norm_num[sq0]
   have scn:(sc:ℝ)≠0:=by norm_num[sc]
   simp_rw [show ∀a b:ℝ,a/(sq0:ℝ)*(b/(sc:ℝ))=a*b/((sc:ℝ)*sq0) by intro a b;ring]
   rw[←sum_div];field_simp [sqn,scn] <;> ring
 · simp only[if_neg e,di,if_neg (show i.val≠j.val from fun v=>e (Fin.ext v)),Int.cast_zero,zero_mul]
   simp_rw [show ∀a b:ℝ,a/(sq0:ℝ)*(b/(sc:ℝ))=a*b/((sc:ℝ)*sq0) by intro a b;ring]
   rw[←sum_div];ring
lemma rNorm(i:I250):(rowL i:ℝ)=∑j:I250,|(rowWord i j:ℝ)|:=by
 unfold rowL;rw[finite_sum];simp only[Nat.cast_sum,Int.cast_natAbs,Int.cast_abs]
lemma qNorm(i:I250):(qrow i:ℝ)=∑j:I250,|(coeffQ i j:ℝ)|:=by
 unfold qrow;rw[finite_sum];simp only[Nat.cast_sum,Int.cast_natAbs,Int.cast_abs]
theorem quantitative (p:∀i:I250,residualOk i=true):
 ‖op Qm‖≤271/100 ∧ ‖1-op Qm*op Tm‖≤1/100:=by
 have H (i:I250):100*rowL i≤2^74 ∧ 100*qrow i≤271*2^26:=of_decide_eq_true (p i)
 have sp:0<(sc:ℝ):=by norm_num[sc]
 have qp:0<(sq0:ℝ):=by norm_num[sq0]
 have pp:0<((sc:ℝ)*(sq0:ℝ)):=mul_pos sp qp
 constructor
 · apply from_rows _ (by norm_num);intro i
   simp only[Qm,realM,Qint,abs_div,abs_of_pos qp]
   rw[←sum_div,←qNorm]
   have z:=((Nat.cast_le (α:=ℝ)).mpr (H i).2)
   simp only[Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at z
   change (qrow i:ℝ)/67108864≤271/100
   linarith
 · rw[←op_mul,←op_one,←op_sub];apply from_rows _ (by norm_num);intro i
   simp only[EqR,Int.cast_mul,abs_div,abs_of_pos pp]
   rw[←sum_div,←rNorm]
   have z:=((Nat.cast_le (α:=ℝ)).mpr (H i).1)
   simp only[Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at z
   rw[show (sc:ℝ)*(sq0:ℝ)=18889465931478580854784 by norm_num[sc,sq0]]
   linarith
theorem true_truncation (p:∀i:I250,residualOk i=true)(c:∀i:I250,valid i=true):
 ∃ R:(I250→ℝ)→L[ℝ](I250→ℝ),op Ttrue*R=1 ∧ R*op Ttrue=1 ∧ ‖R‖≤271/98:=by
 have h:=quantitative p
 have e:1-op Qm*op Ttrue=(1-op Qm*op Tm)+op Qm*(op Tm-op Ttrue):=by rw[mul_sub];abel
 have z:=calc
  ‖1-op Qm*op Ttrue‖≤‖1-op Qm*op Tm‖+‖op Qm*(op Tm-op Ttrue)‖:=e ▸ norm_add_le _ _
  _ ≤ 1/100+(271/100)*(500/2^48):=add_le_add h.2 ((norm_mul_le _ _).trans
    (mul_le_mul h.1 (matrix_enclosure c) (norm_nonneg _) (by norm_num)))
 obtain ⟨R,r1,r2,hr,_⟩:=exterior_inverse (op Ttrue) (op Qm) h.1 z (by norm_num)
 exact ⟨R,r1,r2,hr.trans (by norm_num)⟩
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
