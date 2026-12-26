import SphericalDesigns.FullPole.Geometry
import SphericalDesigns.Direct954.Inverse
import Mathlib.Data.Matrix.Block
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
open Finset EndpointMatrix Matrix
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000
variable {g:ℕ}
def liftM(A:M I250)(B:M (Bool × Fin g)):M (Ext g):=
 Matrix.fromBlocks A 0 0 (Matrix.fromBlocks A 0 0 B)
lemma lift_mul(A B:M I250)(C D:M (Bool × Fin g)):liftM A C*liftM B D=liftM (A*B) (C*D):=by
 simp[liftM,Matrix.fromBlocks_multiply]
lemma lift_sub(A B:M I250)(C D:M (Bool × Fin g)):liftM A C-liftM B D=liftM (A-B) (C-D):=by
 ext i j;rcases i with i|i|i <;> rcases j with j|j|j <;> simp [liftM,Matrix.fromBlocks]
lemma lift_one:liftM (g:=g) 1 1=1:=by simp[liftM]
lemma absrow_bound {ι:Type*}[Fintype ι][DecidableEq ι](A:M ι){b:ℝ}(v:‖op A‖≤b)(i:ι):∑j,|A i j|≤b:=by
 let x:ι→ℝ:=fun j=>if 0≤A i j then 1 else -1
 have hx:‖x‖≤1:=(pi_norm_le_iff_of_nonneg zero_le_one).mpr (by intro j;dsimp[x];split <;>norm_num)
 have E:op A x i=∑j,|A i j|:=by
  rw[op_eval];apply sum_congr rfl;intro j _;dsimp[x];split
  · rw[abs_of_nonneg (by assumption),mul_one]
  · rw[abs_of_neg (lt_of_not_ge (by assumption))];ring
 have H:op A x i≤‖op A x i‖:=le_abs_self _
 rw[←E]
 exact H.trans ((norm_le_pi_norm (op A x) i).trans ((op A).le_opNorm x |>.trans (by nlinarith [norm_nonneg (op A),norm_nonneg x,mul_le_mul_of_nonneg_left hx (norm_nonneg (op A))])))
lemma lift_norm(A:M I250)(B:M (Bool × Fin g)){b:ℝ}(a:‖op A‖≤b)(z:‖op B‖≤b):‖op (liftM A B)‖≤b:=by
 apply from_rows _ ((norm_nonneg _).trans a)
 intro i;rcases i with i|i|i
 · simpa[liftM,Fintype.sum_sum_type] using absrow_bound A a i
 · simpa[liftM,Fintype.sum_sum_type] using absrow_bound A a i
 · simpa[liftM,Fintype.sum_sum_type] using absrow_bound B z i
theorem restored_finite :
 ‖op (liftM (g:=g) Qm 1)‖≤271/100 ∧ ‖1-op (liftM (g:=g) Qm 1)*op (liftM (g:=g) Tm 1)‖≤1/100:=by
 obtain ⟨a,b⟩:=verified_integer_operator
 constructor
 · apply lift_norm _ _ a;rw[op_one];exact (ContinuousLinearMap.norm_id_le (𝕜:=ℝ) (E:=Bool × Fin g → ℝ)).trans (by norm_num)
 · rw[←op_mul,lift_mul,one_mul,←op_one,←lift_one,←op_sub,lift_sub,sub_self]
   apply lift_norm
   · simpa only[op_sub,op_one,op_mul] using b
   · rw[op_zero,norm_zero];norm_num
#print axioms restored_finite
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Full
